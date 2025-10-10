<?php

namespace App\Http\Controllers;

use App\Http\Requests\TemoinRequest;
use App\Models\Temoin;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Models\ParentTemoin;
use Illuminate\Support\Facades\Mail;
use App\Mail\PasswordCreatedMail;


class TemoinController extends Controller
{
    public function index()
    {
        // Retourne tous les temoins en JSON
        $user = request()->user();
        
        // Récupérer l'ID parent depuis la table inscription ou users
        $parentId = $user->id_parent ?? $user->id;
        
        $temoin=ParentTemoin::with(['temoin','parent'])->where('id_parent',$parentId)->get();
        return response()->json($temoin);
    }

  public function store(TemoinRequest $request)
{


    // Vérifiez si l'utilisateur est authentifié
    if (!auth()->check()) {
        return response()->json([
            'message' => 'Utilisateur non authentifié'
        ], 401);
    }

    $validate = $request->validated();

    $temoin = Temoin::create($validate);

    // Générer un mot de passe basé sur le nom + 4 chiffres aléatoires
    $nom = strtolower($validate['nom']);
    $randomNumbers = rand(1000, 9999);
    $generatedPassword = $nom . $randomNumbers;

    // Créer l'utilisateur dans la table users pour permettre la connexion
    User::create([
        'name' => $temoin->prenom . ' ' . $temoin->nom,
        'email' => $temoin->courriel,
        'password' => Hash::make($generatedPassword),
        'id_temoin' => $temoin->id,
    ]);

    ParentTemoin::create([
        'id_parent' => request()->user()->id,
        'id_temoin' => $temoin->id,
        'mot_de_passe' => Hash::make($generatedPassword),
    ]);

    // Envoyer l'email avec les identifiants
    try {
        $userName = $temoin->prenom . ' ' . $temoin->nom;
        Mail::to($temoin->courriel)->send(
            new PasswordCreatedMail($userName, $temoin->courriel, $generatedPassword, 'témoin')
        );
        $emailSent = true;
    } catch (\Exception $e) {
        $emailSent = false;
        \Log::error('Erreur envoi email témoin: ' . $e->getMessage());
    }

    return response()->json([
        'message' => 'Témoin créé avec succès',
        'temoin' => $temoin,
        'password' => $generatedPassword,
        'email' => $temoin->courriel,
        'email_sent' => $emailSent
    ]);
}

public function getParentTemoin(Request $request)
    {
        $user = $request->user();
        if (!$user) {
            return response()->json([
                'message' => 'Utilisateur non authentifié'
            ], 401);
        }

        // $temoins = Temoin::whereHas('parenttemoin', function ($query) use ($user) {
        //     $query->where('id_parent', $user->id);
        // })->get();
         $temoins = ParentTemoin::where('id_parent', $user->id)->with('temoin')->get();
        return response()->json($temoins);
    }
}
