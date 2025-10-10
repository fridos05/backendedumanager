# Installation de MailHog pour Windows

## Option 1 : Téléchargement direct (RECOMMANDÉ)

1. **Téléchargez MailHog** :
   - Allez sur : https://github.com/mailhog/MailHog/releases
   - Téléchargez : `MailHog_windows_amd64.exe`

2. **Renommez le fichier** :
   - Renommez `MailHog_windows_amd64.exe` en `mailhog.exe`

3. **Déplacez-le** :
   - Placez `mailhog.exe` dans : `C:\mailhog\`
   - Ou dans le dossier de votre projet

4. **Lancez MailHog** :
   ```bash
   cd C:\mailhog
   .\mailhog.exe
   ```

5. **Accédez à l'interface web** :
   - Ouvrez votre navigateur : http://localhost:8025
   - Vous verrez l'interface MailHog !

## Configuration Laravel avec MailHog

Modifiez votre fichier `.env` :

```env
MAIL_MAILER=smtp
MAIL_HOST=127.0.0.1
MAIL_PORT=1025
MAIL_USERNAME=null
MAIL_PASSWORD=null
MAIL_ENCRYPTION=null
MAIL_FROM_ADDRESS=fridosegbohou@gmail.com
MAIL_FROM_NAME="EduManager"
```

Puis :
```bash
php artisan config:clear
php artisan test:email philippecoderpro@gmail.com
```

## Avantages de MailHog

✅ **Gratuit** et open source
✅ **Aucune inscription** nécessaire
✅ **100% local** - pas de connexion internet requise
✅ **Interface web** simple et claire
✅ **Capture tous les emails** automatiquement
✅ **Parfait pour le développement**

## Utilisation

1. **Démarrez MailHog** : `.\mailhog.exe`
2. **Envoyez des emails** depuis votre app
3. **Consultez-les** sur : http://localhost:8025
4. **Arrêtez MailHog** : Ctrl+C dans le terminal

## Alternative : Docker

Si vous avez Docker :
```bash
docker run -d -p 1025:1025 -p 8025:8025 mailhog/mailhog
```
