<?php

namespace App\Http\Controllers;

use App\Http\Requests\EleveRequest;
use App\Models\Eleve;
use App\Models\ParentEleve;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use App\Mail\PasswordCreatedMail;

class EleveController extends Controller
{
    public function index()
    {
        // Retourne tous les eleve en JSON
        $user = request()->user();
        
        // Récupérer l'ID parent depuis la table inscription ou users
        $parentId = $user->id_parent ?? $user->id;
        
        $eleve=ParentEleve::with(['eleve','parent'])->where('id_parent',$parentId)->get();
        return response()->json($eleve);
    }
    public function store(EleveRequest $request)
    {
        $user = auth()->user();
        if (!$user) {
            return response()->json([
                'message' => 'Utilisateur non authentifié'
            ], 401);
        }

        $validated = $request->validated();

        // Création élève
        $eleve = Eleve::create($validated);

        // Générer un mot de passe basé sur le nom + 4 chiffres aléatoires
        $nomFamille = strtolower($validated['nom_famille']);
        $randomNumbers = rand(1000, 9999);
        $generatedPassword = $nomFamille . $randomNumbers;

        // Créer l'utilisateur dans la table users pour permettre la connexion
        User::create([
            'name' => $eleve->prenom . ' ' . $eleve->nom_famille,
            'email' => $eleve->courriel,
            'password' => Hash::make($generatedPassword),
            'id_eleve' => $eleve->id,
        ]);

        // Liaison Parent - Élève
        $parentEleve = ParentEleve::create([
            'id_parent' => $user->id,
            'id_eleve' => $eleve->id,
            'mot_de_passe' => Hash::make($generatedPassword),
        ]);

        // Envoyer l'email avec les identifiants
        try {
            $userName = $eleve->prenom . ' ' . $eleve->nom_famille;
            Mail::to($eleve->courriel)->send(
                new PasswordCreatedMail($userName, $eleve->courriel, $generatedPassword, 'élève')
            );
            $emailSent = true;
        } catch (\Exception $e) {
            $emailSent = false;
            \Log::error('Erreur envoi email élève: ' . $e->getMessage());
        }

        return response()->json([
            'message' => 'Élève créé avec succès',
            'eleve' => $eleve,
            'parent_relation' => $parentEleve,
            'password' => $generatedPassword,
            'email' => $eleve->courriel,
            'email_sent' => $emailSent
        ], 201);
    }


    public function getParentEleve(Request $request)
    {
        $user = $request->user();
        if (!$user) {
            return response()->json([
                'message' => 'Utilisateur non authentifié'
            ], 401);
        }

        // $eleves = Eleve::whereHas('parenteleve', function ($query) use ($user) {
        //     $query->where('id_parent', $user->id);
        // })->get();
         $eleves = ParentEleve::where('id_parent', $user->id)->with('eleve')->get();
        return response()->json($eleves);
    }
    
}
