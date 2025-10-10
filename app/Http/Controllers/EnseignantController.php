<?php

namespace App\Http\Controllers;

use App\Http\Requests\EnseignantRequest;
use App\Models\Enseignant;
use App\Models\ParentEnseignant;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Mail;
use App\Mail\PasswordCreatedMail;

class EnseignantController extends Controller
{

    public function index(){

        $user=request()->user();
        
        // Récupérer l'ID parent depuis la table inscription ou users
        $parentId = $user->id_parent ?? $user->id;

        $enseignants=ParentEnseignant::with(['enseignant','parent'])->where('id_parent',$parentId)->get()->map( function($item){
            if ($item->enseignant) {
                $item->associations = $item->enseignant->associations()->with(['eleve','temoin'])->get();
            }
            return $item;
        });
        
        return response()->json($enseignants);
    }

public function mesEleves(Request $request)
{
    $enseignantId = auth()->user()->id_enseignant;

    if (!$enseignantId) {
        return response()->json(['message' => 'Utilisateur non authentifié'], 401);
    }

    // Requête : élèves, témoins et parent
    $associations = DB::table('enseignant_eleve_temoin as eet')
        ->join('eleves', 'eleves.id', '=', 'eet.eleve_id')
        ->leftJoin('temoins', 'temoins.id', '=', 'eet.temoin_id')
        ->join('parent_enseignant as pe', 'pe.id_enseignant', '=', 'eet.enseignant_id')
        ->join('inscription', 'inscription.id', '=', 'pe.id_parent')
        ->where('eet.enseignant_id', $enseignantId)
        ->select(
            'eet.enseignant_id',
            'eleves.id as eleve_id',
            'eleves.nom_famille as eleve_nom',
            'eleves.prenom as eleve_prenom',
            'temoins.id as temoin_id',
            'temoins.nom as temoin_nom',
            'temoins.prenom as temoin_prenom',
            'inscription.id as parent_id',
            'inscription.nom_famille as parent_nom',
            'inscription.prenom_nom as parent_prenom'
        )
        ->get();

    // Liste unique des élèves
    $eleves = $associations
        ->where('eleve_id', '!=', null)
        ->unique('eleve_id')
        ->values();

    // Liste unique des témoins
    $temoins = $associations
        ->where('temoin_id', '!=', null)
        ->unique('temoin_id')
        ->values();

    // Infos parent (unique)
    $parent = $associations->first() ? [
        'parent_id' => $associations->first()->parent_id,
        'parent_nom' => $associations->first()->parent_nom,
        'parent_prenom' => $associations->first()->parent_prenom
    ] : null;

    return response()->json([
        'enseignant_id' => $enseignantId,
        'parent' => $parent,
        'eleves' => $eleves,
        'temoins' => $temoins
    ]);
}




    public function store(EnseignantRequest $request){
        if(!auth()->check()) {
            return response()->json([
                'message' =>'Utilisateur non authentifié'
            ],401);
        }
        $validate=$request->validated();

        $enseignant = Enseignant::create($validate);

        // Générer un mot de passe basé sur le nom + 4 chiffres aléatoires
        $nomFamille = strtolower($validate['nom_famille']);
        $randomNumbers = rand(1000, 9999);
        $generatedPassword = $nomFamille . $randomNumbers;

        // Créer l'utilisateur dans la table users pour permettre la connexion
        User::create([
            'name' => $enseignant->prenom . ' ' . $enseignant->nom_famille,
            'email' => $enseignant->courriel,
            'password' => Hash::make($generatedPassword),
            'id_enseignant' => $enseignant->id,
        ]);

        ParentEnseignant::create([
            'id_parent'=>request()->user()->id,
            'id_enseignant'=>$enseignant->id,
            'mot_de_passe' => Hash::make($generatedPassword),
        ]);
        
        // Envoyer l'email avec les identifiants
        try {
            $userName = $enseignant->prenom . ' ' . $enseignant->nom_famille;
            Mail::to($enseignant->courriel)->send(
                new PasswordCreatedMail($userName, $enseignant->courriel, $generatedPassword, 'enseignant')
            );
            $emailSent = true;
        } catch (\Exception $e) {
            $emailSent = false;
            \Log::error('Erreur envoi email enseignant: ' . $e->getMessage());
        }
        
        return response()->json([
            'message' => 'Enseignant créé avec succès',
            'enseignant' => $enseignant,
            'password' => $generatedPassword,
            'email' => $enseignant->courriel,
            'email_sent' => $emailSent
        ]);

    }
    public function getStats()
{
    $user = request()->user();

    // On récupère uniquement les enseignants liés à ce parent
    $enseignants = ParentEnseignant::where('id_parent', $user->id)
        ->with('enseignant')
        ->get();

    $total = $enseignants->count();
    
    // ⚠️ Ici je suppose que ton modèle Enseignant a une colonne "status"
    $actifs = $enseignants->where('enseignant.status', 'actif')->count();
    $inactifs = $enseignants->where('enseignant.status', 'inactif')->count();

    return response()->json([
        'total' => $total,
        'actifs' => $actifs,
        'inactifs' => $inactifs
    ]);
}


}

