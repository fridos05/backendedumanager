<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('eleves', function (Blueprint $table) {
            $table->id();
            $table->string('prenom');
            $table->string('nom_famille');
            $table->string('courriel')->unique();
            $table->string('telephone')->nullable();
            $table->foreignId('niveau_id')->constrained('niveaux')->onDelete('cascade');
            $table->timestamps();
        });
    }

    public function down(): void {
        Schema::dropIfExists('eleves');
    }
};
