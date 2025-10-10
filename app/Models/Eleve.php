<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Eleve extends Model
{
    use HasFactory;
    protected $table = "eleves";
    protected $fillable = [
        'nom_famille',
        'prenom',
        'courriel',
        'telephone',
        'niveau_id'
    ];

    public function parenteleve(){
            return $this->hasMany(ParentEleve::class,'id_eleve');
        }
    public function niveau(){
        return $this->belongsTo(Niveau::class);
    }

     public function associationEleve()
    {
        return $this->hasMany(EnseignantEleveTemoin::class, 'eleve_id');
    }

}
