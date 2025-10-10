<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\ParentEleve;
use App\Models\ParentEnseignant;
use App\Models\ParentTemoin;
use App\Models\Seance;

class ParentController extends Controller
{
    public function getStats(Request $request)
    {
        $parent = $request->user();
        $parentId = $parent->id_parent ?? $parent->id;

        return response()->json([
            'enseignants' => ParentEnseignant::where('id_parent', $parentId)->count(),
            'eleves'      => ParentEleve::where('id_parent', $parentId)->count(),
            'temoins'     => ParentTemoin::where('id_parent', $parentId)->count(),
            'seances'     => Seance::where('id_parent', $parentId)->count(),
            'seances_en_attente' => Seance::where('id_parent', $parentId)
                ->where('validee_par_parent', false)
                ->count(),
            'seances_confirmees' => Seance::where('id_parent', $parentId)
                ->where('validee_par_parent', true)
                ->where('validee_par_temoin', false)
                ->count(),
            'seances_validees' => Seance::where('id_parent', $parentId)
                ->where('validee_par_temoin', true)
                ->count(),
        ]);
    }
}
