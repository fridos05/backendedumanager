<?php

require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\Mail;
use App\Mail\PasswordCreatedMail;

echo "🧪 Test d'envoi d'email réel...\n\n";

$testEmail = 'philippecoderpro@gmail.com';
$testPassword = 'ogoubi1234';

try {
    echo "📤 Envoi d'un email à: $testEmail\n";
    echo "🔑 Mot de passe: $testPassword\n\n";
    
    Mail::to($testEmail)->send(
        new PasswordCreatedMail(
            'Philippe OGOUBI',
            $testEmail,
            $testPassword,
            'enseignant'
        )
    );
    
    echo "✅ Email envoyé avec succès!\n";
    echo "\n📧 Vérifications:\n";
    echo "   1. Allez sur https://mailtrap.io\n";
    echo "   2. Vérifiez l'inbox\n";
    echo "   3. Vous devriez voir un email pour: $testEmail\n";
    echo "   4. Le mot de passe devrait être: $testPassword\n";
    
} catch (Exception $e) {
    echo "❌ Erreur lors de l'envoi:\n";
    echo "   " . $e->getMessage() . "\n";
    echo "\n💡 Détails de l'erreur:\n";
    echo $e->getTraceAsString() . "\n";
}

echo "\n";
