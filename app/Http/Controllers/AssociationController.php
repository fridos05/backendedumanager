<?php
// app/Http/Controllers/ListeController.php
namespace App\Http\Controllers;

use App\Models\Eleve;
use App\Models\EnseignantEleveTemoin;
use App\Models\Temoin;
use App\Models\Inscription;
use Illuminate\Http\Request;

class AssociationController extends Controller
{
    public function store(Request $request)
    {
        $parent = Inscription::find(auth()->id());

        if (!$parent) {
            return response()->json(['message' => 'Non authentifié.'], 401);
        }

        $validated = $request->validate([
            'enseignant_id' => 'required|integer',
            'eleves' => 'required|array',
            'eleves.*' => 'required|integer',
            'temoin_id' => 'nullable|integer'
        ]);

        $associations = [];
        
        // Créer une association pour chaque élève
        foreach ($validated['eleves'] as $eleveId) {
            $association = EnseignantEleveTemoin::firstOrCreate([
                'enseignant_id' => $validated['enseignant_id'],
                'eleve_id' => $eleveId,
                'temoin_id' => $validated['temoin_id'] ?? null,
            ]);
            
            $associations[] = $association;
        }

        return response()->json([
            'message' => 'Associations créées avec succès',
            'associations' => $associations,
            'count' => count($associations)
        ], 201);
    }
}
