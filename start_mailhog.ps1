# Script pour télécharger et lancer MailHog automatiquement
Write-Host "🚀 Démarrage de MailHog..." -ForegroundColor Cyan

$mailhogPath = ".\mailhog.exe"
$downloadUrl = "https://github.com/mailhog/MailHog/releases/download/v1.0.1/MailHog_windows_amd64.exe"

# Vérifier si MailHog existe
if (-not (Test-Path $mailhogPath)) {
    Write-Host "📥 MailHog non trouvé. Téléchargement..." -ForegroundColor Yellow
    
    try {
        Invoke-WebRequest -Uri $downloadUrl -OutFile $mailhogPath
        Write-Host "✅ MailHog téléchargé avec succès!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Erreur lors du téléchargement:" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
        Write-Host "`n💡 Téléchargez manuellement depuis:" -ForegroundColor Yellow
        Write-Host "   https://github.com/mailhog/MailHog/releases" -ForegroundColor White
        exit 1
    }
}

Write-Host "`n✅ MailHog prêt!" -ForegroundColor Green
Write-Host "`n📧 Interface web: http://localhost:8025" -ForegroundColor Cyan
Write-Host "🔧 SMTP Server: 127.0.0.1:1025" -ForegroundColor Cyan
Write-Host "`n⚠️  Appuyez sur Ctrl+C pour arrêter MailHog" -ForegroundColor Yellow
Write-Host "`n" -NoNewline

# Lancer MailHog
& $mailhogPath
