<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Mail;
use App\Mail\PasswordCreatedMail;

class TestEmailCommand extends Command
{
    protected $signature = 'test:email {email}';
    protected $description = 'Tester l\'envoi d\'email avec mot de passe';

    public function handle()
    {
        $email = $this->argument('email');
        
        $this->info("📤 Envoi d'un email de test à: $email");
        
        try {
            Mail::to($email)->send(
                new PasswordCreatedMail(
                    'Philippe OGOUBI',
                    $email,
                    'ogoubi1234',
                    'enseignant'
                )
            );
            
            $this->info("✅ Email envoyé avec succès!");
            $this->info("📧 Vérifiez Mailtrap: https://mailtrap.io");
            
            return 0;
        } catch (\Exception $e) {
            $this->error("❌ Erreur: " . $e->getMessage());
            return 1;
        }
    }
}
