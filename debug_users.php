<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\DB;

echo "=== DEBUG UTILISATEURS ===\n\n";

// Users
echo "Table USERS:\n";
$users = DB::table('users')->get();
foreach ($users as $user) {
    echo "ID: {$user->id}, Email: {$user->email}, id_parent: " . ($user->id_parent ?? 'NULL') . ", id_enseignant: " . ($user->id_enseignant ?? 'NULL') . "\n";
}

echo "\n\nTable INSCRIPTION (Parents):\n";
$parents = DB::table('inscription')->get();
foreach ($parents as $parent) {
    echo "ID: {$parent->id}, Nom: {$parent->prenom_nom}, Email: {$parent->courriel}\n";
}

echo "\n\nTable PARENT_ENSEIGNANT:\n";
$pe = DB::table('parent_enseignant')->get();
foreach ($pe as $item) {
    echo "id_parent: {$item->id_parent}, id_enseignant: {$item->id_enseignant}\n";
}

echo "\n\nTable PARENT_ELEVE:\n";
$peleve = DB::table('parent_eleve')->get();
foreach ($peleve as $item) {
    echo "id_parent: {$item->id_parent}, id_eleve: {$item->id_eleve}\n";
}

echo "\n";
