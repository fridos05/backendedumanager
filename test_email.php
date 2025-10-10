<?php

require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\Mail;
use App\Mail\PasswordCreatedMail;

echo "🧪 Test d'envoi d'email avec Mailtrap...\n\n";

try {
    echo "📤 Envoi d'un email de test...\n";
    
    Mail::to('test@example.com')->send(
        new PasswordCreatedMail(
            'Jean Dupont',
            'jean.dupont@example.com',
            'dupont1234',
            'élève'
        )
    );
    
    echo "✅ Email envoyé avec succès!\n";
    echo "\n📧 Vérifiez votre boîte Mailtrap: https://mailtrap.io\n";
    echo "   Vous devriez voir un email avec:\n";
    echo "   - Destinataire: test@example.com\n";
    echo "   - Sujet: Vos identifiants de connexion - EduManager\n";
    echo "   - Mot de passe: dupont1234\n";
    
} catch (Exception $e) {
    echo "❌ Erreur lors de l'envoi:\n";
    echo "   " . $e->getMessage() . "\n";
    echo "\n💡 Vérifiez:\n";
    echo "   1. Les identifiants Mailtrap dans le .env\n";
    echo "   2. La connexion internet\n";
    echo "   3. Les logs: storage/logs/laravel.log\n";
}

echo "\n";
