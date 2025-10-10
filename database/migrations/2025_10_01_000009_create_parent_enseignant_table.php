<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('parent_enseignant', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_parent')->constrained('inscription')->cascadeOnDelete();
            $table->foreignId('id_enseignant')->constrained('enseignants')->cascadeOnDelete();
            $table->string('mot_de_passe');
            $table->timestamps();
        });
    }

    public function down(): void {
        Schema::dropIfExists('parent_enseignant');
    }
};
