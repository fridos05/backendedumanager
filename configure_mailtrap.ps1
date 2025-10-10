# Script de configuration automatique de Mailtrap pour EduManager
Write-Host "🔧 Configuration de Mailtrap pour EduManager..." -ForegroundColor Cyan

$envPath = ".env"

# Vérifier si le fichier .env existe
if (-not (Test-Path $envPath)) {
    Write-Host "❌ Fichier .env introuvable!" -ForegroundColor Red
    Write-Host "   Copiez .env.example vers .env d'abord" -ForegroundColor Yellow
    exit 1
}

# Lire le contenu du fichier .env
$envContent = Get-Content $envPath -Raw

# Configuration Mailtrap
$mailConfig = @{
    'MAIL_MAILER' = 'smtp'
    'MAIL_HOST' = 'live.smtp.mailtrap.io'
    'MAIL_PORT' = '587'
    'MAIL_USERNAME' = 'api'
    'MAIL_PASSWORD' = '7c4293a551888c2cae7dd3c2b0021827'
    'MAIL_ENCRYPTION' = 'tls'
    'MAIL_FROM_ADDRESS' = 'noreply@edumanager.com'
    'MAIL_FROM_NAME' = '"EduManager"'
}

Write-Host "📝 Mise à jour du fichier .env..." -ForegroundColor Yellow

foreach ($key in $mailConfig.Keys) {
    $value = $mailConfig[$key]
    
    # Vérifier si la clé existe déjà
    if ($envContent -match "(?m)^$key=.*$") {
        # Remplacer la valeur existante
        $envContent = $envContent -replace "(?m)^$key=.*$", "$key=$value"
        Write-Host "   ✓ $key mis à jour" -ForegroundColor Green
    } else {
        # Ajouter la nouvelle ligne
        $envContent += "`n$key=$value"
        Write-Host "   + $key ajouté" -ForegroundColor Green
    }
}

# Sauvegarder le fichier
$envContent | Set-Content $envPath -NoNewline

Write-Host "`n✅ Configuration Mailtrap terminée!" -ForegroundColor Green
Write-Host "`n📋 Prochaines étapes:" -ForegroundColor Cyan
Write-Host "   1. Nettoyez le cache Laravel:" -ForegroundColor White
Write-Host "      php artisan config:clear" -ForegroundColor Gray
Write-Host "      php artisan cache:clear" -ForegroundColor Gray
Write-Host "`n   2. Redémarrez le serveur:" -ForegroundColor White
Write-Host "      php artisan serve --host=10.194.231.104 --port=8000" -ForegroundColor Gray
Write-Host "`n   3. Testez l'envoi d'email en créant un élève/enseignant/témoin" -ForegroundColor White
Write-Host "`n📧 Les emails seront visibles sur: https://mailtrap.io" -ForegroundColor Cyan
