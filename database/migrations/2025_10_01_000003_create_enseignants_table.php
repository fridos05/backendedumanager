<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('enseignants', function (Blueprint $table) {
            $table->id();
            $table->string('prenom');
            $table->string('nom_famille');
            $table->string('courriel')->unique();
            $table->string('telephone')->nullable();
            $table->enum('mode_paiement', ['Mensuel', 'Horaire'])->default('Mensuel');
            $table->decimal('salaire', 10, 2)->nullable();
            $table->timestamps();
        });
    }

    public function down(): void {
        Schema::dropIfExists('enseignants');
    }
};
