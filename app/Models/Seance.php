<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;
use App\Models\Eleve;
use App\Models\Enseignant;
use App\Models\Temoin;


class Seance extends Model
{
    use HasFactory,HasApiTokens;

    protected $table = 'seances';
    protected $primaryKey = 'id_seance';

    protected $fillable = [
        'id_enseignant',
        'id_eleve',
        'id_temoin',
        'id_parent',
        'rapport_id',
        'jour',
        'heure',
        'matiere',
        'statut',
        'validee_par_parent',
        'validee_par_temoin',
    ];

    protected $casts = [
        'validee_par_parent' => 'boolean',
        'validee_par_temoin' => 'boolean',
    ];

    // Relations
    public function eleve()
    {
        return $this->belongsTo(Eleve::class, 'id_eleve');
    }

    public function enseignant()
    {
        return $this->belongsTo(Enseignant::class, 'id_enseignant');
    }

    public function temoin()
    {
        return $this->belongsTo(Temoin::class, 'id_temoin');
    }

    public function parent()
    {
        return $this->belongsTo(\App\Models\User::class, 'id_parent');
    }

    public function rapport()
    {
        return $this->belongsTo(\App\Models\Rapport::class, 'rapport_id');
    }
}
