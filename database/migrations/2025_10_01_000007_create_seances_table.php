<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('seances', function (Blueprint $table) {
            $table->id('id_seance');
            $table->foreignId('id_enseignant')->nullable()->constrained('enseignants')->nullOnDelete();
            $table->foreignId('id_eleve')->constrained('eleves')->cascadeOnDelete();
            $table->foreignId('id_temoin')->nullable()->constrained('temoins')->nullOnDelete();
            $table->foreignId('id_parent')->constrained('inscription')->cascadeOnDelete();
            $table->foreignId('rapport_id')->nullable()->constrained('rapports')->nullOnDelete();
            $table->string('jour');
            $table->string('heure');
            $table->string('matiere');
            $table->string('statut')->default('en_attente_validation');
            $table->boolean('validee_par_parent')->default(false);
            $table->boolean('validee_par_temoin')->default(false);
            $table->timestamps();
        });
    }

    public function down(): void {
        Schema::dropIfExists('seances');
    }
};
