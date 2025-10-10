<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('inscription', function (Blueprint $table) {
            $table->id();
            $table->string('prenom_nom')->nullable();
            $table->string('nom_famille')->nullable();
            $table->string('courriel')->unique();
            $table->string('mot_de_passe');
            $table->boolean('confirmation')->default(false);
            $table->timestamps();
        });
    }

    public function down(): void {
        Schema::dropIfExists('inscription');
    }
};
