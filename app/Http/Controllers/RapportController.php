<?php

namespace App\Http\Controllers;

use App\Models\Rapport;
use App\Models\ParentEnseignant;
use App\Models\Seance;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class RapportController extends Controller
{
    // Lister tous les rapports de l'enseignant connecté
    public function index()
    {
        $parentEnseignant = ParentEnseignant::find(auth()->id());

        if (!$parentEnseignant) {
            return response()->json(['message' => 'Non authentifié.'], 401);
        }

        $rapports = Rapport::where('id_enseignant', $parentEnseignant->id_enseignant)
            ->orderBy('date_rapport', 'desc')
            ->get();

        return response()->json($rapports);
    }

    // Enregistrer un nouveau rapport
    public function store(Request $request)
    {
        $parentEnseignant = ParentEnseignant::find(auth()->id());

        if (!$parentEnseignant) {
            return response()->json(['message' => 'Non authentifié.'], 401);
        }

        $validated = $request->validate([
            'parent_id' => 'required',
            'date'        => 'required|date',
            'heure_debut' => 'required|date_format:H:i',
            'heure_fin'   => 'required|date_format:H:i|after:heure_debut',
            'contenu'     => 'required|string',
        ]);
        $enseignantId = auth()->user()->id_enseignant;
        $rapport = Rapport::create([
            'id_enseignant' => $enseignantId,
            'date_rapport'  => $validated['date'],
            'id_parent' => $validated['parent_id'],
            'heure_debut'   => $validated['heure_debut'],
            'heure_fin'     => $validated['heure_fin'],
            'contenu'       => $validated['contenu'],
        ]);

        return response()->json([
            'message' => 'Rapport enregistré avec succès',
            'rapport' => $rapport
        ], 201);
    }

    // Voir un rapport en détail
    public function show($id)
    {
        $parentEnseignant = ParentEnseignant::find(auth()->id());

        if (!$parentEnseignant) {
            return response()->json(['message' => 'Non authentifié.'], 401);
        }

        $rapport = Rapport::where('id', $id)
            ->where('id_enseignant', $parentEnseignant->id_enseignant) // ✅ correction
            ->firstOrFail();

        return response()->json($rapport);
    }

    public function mesRapports(Request $request)
    {
        $user = $request->user();
        $parentId = $user->id_parent ?? $user->id;

        try {
            // Utiliser la méthode rapportsValides qui est déjà bien configurée
            $seances = Seance::where('id_parent', $parentId)
                ->where('validee_par_temoin', true)
                ->whereNotNull('rapport_id')
                ->with(['rapport', 'eleve', 'enseignant'])
                ->orderBy('updated_at', 'desc')
                ->get();

            // Formater les données pour correspondre à l'ancien format
            $rapports = $seances->map(function($seance) {
                return [
                    'id' => $seance->rapport_id,
                    'date_rapport' => $seance->rapport->date_rapport ?? null,
                    'heure_debut' => $seance->rapport->heure_debut ?? $seance->heure,
                    'heure_fin' => $seance->rapport->heure_fin ?? $seance->heure,
                    'contenu' => $seance->rapport->contenu ?? '',
                    'enseignant_nom' => $seance->enseignant->nom_famille ?? '',
                    'enseignant_prenom' => $seance->enseignant->prenom ?? '',
                    'eleve_nom' => $seance->eleve->nom_famille ?? '',
                    'eleve_prenom' => $seance->eleve->prenom ?? '',
                    'matiere' => $seance->matiere,
                    'jour' => $seance->jour,
                ];
            });

            return response()->json($rapports);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Erreur lors du chargement des rapports',
                'error' => $e->getMessage()
            ], 500);
        }
    }
public function supprimerRapport($id)
{
    $user = request()->user();

    // Vérifier si le rapport appartient bien à un de ses élèves
    $rapport = DB::table('rapport')
        ->where('id', $id)
        ->first();

    if (!$rapport) {
        return response()->json(['message' => 'Rapport non trouvé'], 404);
    }

    // Supprimer
    DB::table('rapport')->where('id', $id)->delete();

    return response()->json(['message' => 'Rapport supprimé avec succès']);
}

    // Créer un rapport pour une séance (enseignant)
    public function creerRapportSeance(Request $request, $seanceId)
    {
        $user = auth()->user();
        $enseignantId = $user->id_enseignant;

        if (!$enseignantId) {
            return response()->json(['message' => 'Enseignant non authentifié'], 401);
        }

        $seance = Seance::find($seanceId);
        
        if (!$seance) {
            return response()->json(['message' => 'Séance introuvable'], 404);
        }

        // Vérifier que c'est bien l'enseignant de cette séance
        if ($seance->id_enseignant != $enseignantId) {
            return response()->json(['message' => 'Non autorisé'], 403);
        }

        // Vérifier que la séance est validée par le parent
        if (!$seance->validee_par_parent) {
            return response()->json(['message' => 'La séance doit être validée par le parent'], 400);
        }

        // Vérifier qu'il n'y a pas déjà un rapport
        if ($seance->rapport_id) {
            return response()->json(['message' => 'Un rapport existe déjà pour cette séance'], 400);
        }

        $validated = $request->validate([
            'contenu' => 'required|string',
        ]);

        // Créer le rapport
        $rapport = Rapport::create([
            'id_enseignant' => $enseignantId,
            'id_parent' => $seance->id_parent,
            'date' => now()->toDateString(),
            'heure_debut' => $seance->heure,
            'heure_fin' => $seance->heure,
            'contenu' => $validated['contenu'],
        ]);

        // Lier le rapport à la séance
        $seance->rapport_id = $rapport->id;
        $seance->save();

        return response()->json([
            'message' => 'Rapport créé avec succès. En attente de validation du témoin.',
            'rapport' => $rapport,
            'seance' => $seance,
        ], 201);
    }

    // Récupérer les rapports validés pour le parent
    public function rapportsValides()
    {
        $user = auth()->user();
        $parentId = $user->id_parent ?? $user->id;

        try {
            $seances = Seance::where('id_parent', $parentId)
                ->where('validee_par_temoin', true)
                ->whereNotNull('rapport_id')
                ->get();

            $rapports = [];
            
            foreach ($seances as $seance) {
                // Récupérer le rapport manuellement
                $rapport = Rapport::find($seance->rapport_id);
                
                if ($rapport) {
                    $rapports[] = [
                        'id' => $rapport->id,
                        'date_rapport' => $rapport->date ?? null,
                        'heure_debut' => $rapport->heure_debut ?? $seance->heure,
                        'heure_fin' => $rapport->heure_fin ?? $seance->heure,
                        'contenu' => $rapport->contenu ?? '',
                        'enseignant_nom' => $seance->enseignant->nom_famille ?? '',
                        'enseignant_prenom' => $seance->enseignant->prenom ?? '',
                        'eleve_nom' => $seance->eleve->nom_famille ?? '',
                        'eleve_prenom' => $seance->eleve->prenom ?? '',
                        'matiere' => $seance->matiere,
                        'jour' => $seance->jour,
                    ];
                }
            }

            return response()->json($rapports);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Erreur lors du chargement des rapports',
                'error' => $e->getMessage()
            ], 500);
        }
    }

}

