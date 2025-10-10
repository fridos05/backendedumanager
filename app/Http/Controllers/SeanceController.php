<?php

namespace App\Http\Controllers;

use App\Models\Eleve;
use Illuminate\Http\Request;
use App\Models\Seance;

class SeanceController extends Controller
{
    // Récupérer toutes les séances
    public function index()
    {
        $seances = Seance::all();
        return response()->json($seances);
    }

    // Enregistrer une ou plusieurs séances
    public function store(Request $request)
{
    $validated = $request->validate([
        'seances' => 'required|array',
        'seances.*.jour' => 'required|string',
        'seances.*.heure' => 'required|string',
        'seances.*.matiere' => 'required|string',
        'seances.*.eleve_id' => 'required|integer|exists:eleves,id',
        'seances.*.temoin_id' => 'nullable|integer|exists:temoins,id',  // Nullable car optionnel
        'seances.*.parent_id' => 'required|integer|exists:inscription,id',  // Corrigé: inscription au lieu de parents
        'seances.*.enseignant_id' => 'nullable|integer|exists:enseignants,id',  // Optionnel si envoyé par le parent
    ]);

    // Récupérer l'ID de l'enseignant selon le rôle de l'utilisateur
    $user = auth()->user();
    $enseignantId = null;
    
    // Si c'est un enseignant qui crée la séance
    if (isset($user->id_enseignant) && $user->id_enseignant) {
        $enseignantId = $user->id_enseignant;
    } 
    // Si c'est un parent, récupérer l'enseignant depuis la validation ou mettre NULL
    else if (isset($validated['seances'][0]['enseignant_id'])) {
        $enseignantId = $validated['seances'][0]['enseignant_id'];
    }

    $savedSeances = [];

    foreach ($validated['seances'] as $data) {
        $savedSeances[] = Seance::create([
            'id_enseignant' => $enseignantId ?? $data['enseignant_id'] ?? null,
            'id_eleve' => $data['eleve_id'],
            'id_temoin' => $data['temoin_id'] ?? null,  
            'id_parent' => $data['parent_id'],
            'jour' => $data['jour'],
            'heure' => $data['heure'],
            'matiere' => $data['matiere'],
        ]);
    }

    return response()->json([
        'message' => 'Séances enregistrées avec succès',
        'seances' => $savedSeances,
    ], 201);
}
    public function indexEleve()
{
    $eleveId = auth()->user()->id_eleve; // ID de l'élève connecté
    if (!$eleveId) {
        return response()->json(['message' => 'Élève non authentifié'], 401);
    }

    $seances = Seance::where('id_eleve', $eleveId)->get(); // 🔹 filtrer ici
    return response()->json($seances);
}

    public function indexTemoin()
{
    $temoinId = auth()->user()->id_temoin; 
    if (!$temoinId) {
        return response()->json(['message' => 'Témoin non authentifié'], 401);
    }

    $seances = Seance::where('id_temoin', $temoinId)->get(); 
    return response()->json($seances);
}

    public function indexParent()
{
    $user = auth()->user();
    $parentId = $user->id_parent ?? $user->id; // Parent peut se connecter directement
    
    if (!$parentId) {
        return response()->json(['message' => 'Parent non authentifié'], 401);
    }

    $seances = Seance::where('id_parent', $parentId)
        ->with(['eleve', 'enseignant', 'temoin'])
        ->get(); 
    return response()->json($seances);
}

    // Récupérer les séances de l'enseignant connecté
    public function indexEnseignant()
    {
        $enseignantId = auth()->user()->id_enseignant;
        if (!$enseignantId) {
            return response()->json(['message' => 'Enseignant non authentifié'], 401);
        }

        $seances = Seance::where('id_enseignant', $enseignantId)->get();
        return response()->json($seances);
    }

    // Créer une séance par l'enseignant (statut: en_attente_validation)
    public function storeByEnseignant(Request $request)
    {
        $user = auth()->user();
        if (!$user->id_enseignant) {
            return response()->json(['message' => 'Enseignant non authentifié'], 401);
        }

        $validated = $request->validate([
            'jour' => 'required|string',
            'heure' => 'required|string',
            'matiere' => 'required|string',
            'eleve_id' => 'required|integer|exists:eleves,id',
            'temoin_id' => 'nullable|integer|exists:temoins,id',
        ]);

        // Récupérer le parent de l'élève
        $eleve = Eleve::with('parenteleve')->find($validated['eleve_id']);
        if (!$eleve || $eleve->parenteleve->isEmpty()) {
            return response()->json(['message' => 'Élève ou parent introuvable'], 404);
        }

        $parentId = $eleve->parenteleve->first()->id_parent;

        $seance = Seance::create([
            'id_enseignant' => $user->id_enseignant,
            'id_eleve' => $validated['eleve_id'],
            'id_temoin' => $validated['temoin_id'] ?? null,
            'id_parent' => $parentId,
            'jour' => $validated['jour'],
            'heure' => $validated['heure'],
            'matiere' => $validated['matiere'],
            'statut' => 'en_attente_validation',
            'validee_par_parent' => false,
            'validee_par_temoin' => false,
        ]);

        return response()->json([
            'message' => 'Séance créée avec succès. En attente de validation du parent.',
            'seance' => $seance,
        ], 201);
    }

    // Valider une séance par le parent
    public function validerParParent(Request $request, $id)
    {
        $user = auth()->user();
        $parentId = $user->id_parent ?? $user->id;

        $seance = Seance::find($id);
        
        if (!$seance) {
            return response()->json(['message' => 'Séance introuvable'], 404);
        }

        // Vérifier que c'est bien le parent de cette séance
        if ($seance->id_parent != $parentId) {
            return response()->json(['message' => 'Non autorisé'], 403);
        }

        $seance->validee_par_parent = true;
        $seance->statut = 'validee_par_parent';
        $seance->save();

        return response()->json([
            'message' => 'Séance approuvée avec succès',
            'seance' => $seance,
        ]);
    }

    // Refuser une séance par le parent
    public function refuserParParent(Request $request, $id)
    {
        $user = auth()->user();
        $parentId = $user->id_parent ?? $user->id;

        $seance = Seance::find($id);
        
        if (!$seance) {
            return response()->json(['message' => 'Séance introuvable'], 404);
        }

        // Vérifier que c'est bien le parent de cette séance
        if ($seance->id_parent != $parentId) {
            return response()->json(['message' => 'Non autorisé'], 403);
        }

        $seance->statut = 'refusee';
        $seance->save();

        return response()->json([
            'message' => 'Séance refusée',
            'seance' => $seance,
        ]);
    }

    // Récupérer les séances en attente de validation pour le parent
    public function seancesEnAttente()
    {
        $user = auth()->user();
        $parentId = $user->id_parent ?? $user->id;

        $seances = Seance::where('id_parent', $parentId)
            ->where('validee_par_parent', false)
            ->where('statut', 'en_attente_validation')
            ->with(['eleve', 'enseignant', 'temoin'])
            ->get();

        return response()->json($seances);
    }

    // Valider une séance par le témoin (confirmer qu'elle a eu lieu)
    public function validerParTemoin(Request $request, $id)
    {
        $user = auth()->user();
        $temoinId = $user->id_temoin;

        if (!$temoinId) {
            return response()->json(['message' => 'Témoin non authentifié'], 401);
        }

        $seance = Seance::find($id);
        
        if (!$seance) {
            return response()->json(['message' => 'Séance introuvable'], 404);
        }

        // Vérifier que c'est bien le témoin de cette séance
        if ($seance->id_temoin != $temoinId) {
            return response()->json(['message' => 'Non autorisé'], 403);
        }

        // Vérifier que la séance a été validée par le parent
        if (!$seance->validee_par_parent) {
            return response()->json(['message' => 'La séance doit d\'abord être validée par le parent'], 400);
        }

        $seance->validee_par_temoin = true;
        $seance->statut = 'validee_par_temoin';
        $seance->save();

        return response()->json([
            'message' => 'Séance validée avec succès. L\'enseignant peut maintenant rédiger le rapport.',
            'seance' => $seance,
        ]);
    }

    // Récupérer les séances à valider pour le témoin (approuvées par parent mais pas encore validées par témoin)
    public function seancesAValiderTemoin()
    {
        $user = auth()->user();
        $temoinId = $user->id_temoin;

        if (!$temoinId) {
            return response()->json(['message' => 'Témoin non authentifié'], 401);
        }

        $seances = Seance::where('id_temoin', $temoinId)
            ->where('validee_par_parent', true)
            ->where('validee_par_temoin', false)
            ->whereNotNull('rapport_id') // Seulement les séances avec rapport
            ->with(['eleve', 'enseignant', 'rapport'])
            ->get();

        return response()->json($seances);
    }

    // Reprogrammer une séance (enseignant)
    public function reprogrammer(Request $request, $id)
    {
        $user = auth()->user();
        $enseignantId = $user->id_enseignant;

        if (!$enseignantId) {
            return response()->json(['message' => 'Enseignant non authentifié'], 401);
        }

        $seance = Seance::find($id);
        
        if (!$seance) {
            return response()->json(['message' => 'Séance introuvable'], 404);
        }

        // Vérifier que c'est bien l'enseignant de cette séance
        if ($seance->id_enseignant != $enseignantId) {
            return response()->json(['message' => 'Non autorisé'], 403);
        }

        // Valider les nouvelles données
        $validated = $request->validate([
            'jour' => 'required|string',
            'heure' => 'required|string',
        ]);

        // Mettre à jour la séance
        $seance->jour = $validated['jour'];
        $seance->heure = $validated['heure'];
        
        // Réinitialiser les validations si la séance était déjà validée
        if ($seance->validee_par_parent || $seance->validee_par_temoin) {
            $seance->validee_par_parent = false;
            $seance->validee_par_temoin = false;
            $seance->statut = 'en_attente_validation';
        }
        
        $seance->save();

        return response()->json([
            'message' => 'Séance reprogrammée avec succès. En attente de validation du parent.',
            'seance' => $seance,
        ]);
    }
}
