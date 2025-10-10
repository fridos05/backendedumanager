<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;


class Rapport extends Model
{
    use HasFactory,HasApiTokens;
    protected $table="rapports";
    protected $primaryKey = 'id';
    
    protected $fillable = [
        'id_enseignant',
        'id_parent',
        'date',
        'heure_debut',
        'heure_fin',
        'contenu',
    ];
        
}