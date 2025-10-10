<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\DB;

echo "=== DEBUG TÉLÉPHONES ===\n\n";

echo "Enseignants:\n";
$ens = DB::table('enseignants')->limit(3)->get(['id', 'prenom', 'nom_famille', 'telephone']);
foreach ($ens as $e) {
    echo "ID: {$e->id}, Nom: {$e->prenom} {$e->nom_famille}, Tel: " . ($e->telephone ?? 'NULL') . "\n";
}

echo "\n\nÉlèves:\n";
$eleves = DB::table('eleves')->limit(3)->get(['id', 'prenom', 'nom_famille', 'telephone']);
foreach ($eleves as $e) {
    echo "ID: {$e->id}, Nom: {$e->prenom} {$e->nom_famille}, Tel: " . ($e->telephone ?? 'NULL') . "\n";
}

echo "\n\nTémoins:\n";
$temoins = DB::table('temoins')->limit(3)->get(['id', 'prenom', 'nom', 'telephone']);
foreach ($temoins as $t) {
    echo "ID: {$t->id}, Nom: {$t->prenom} {$t->nom}, Tel: " . ($t->telephone ?? 'NULL') . "\n";
}

echo "\n\nTest relation ParentEnseignant:\n";
$pe = DB::table('parent_enseignant')
    ->join('enseignants', 'enseignants.id', '=', 'parent_enseignant.id_enseignant')
    ->select('parent_enseignant.*', 'enseignants.prenom', 'enseignants.nom_famille', 'enseignants.telephone')
    ->limit(3)
    ->get();
    
foreach ($pe as $item) {
    echo "Enseignant: {$item->prenom} {$item->nom_famille}, Tel: " . ($item->telephone ?? 'NULL') . "\n";
}

echo "\n";
