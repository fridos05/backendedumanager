# Configuration de l'envoi d'emails - EduManager

## Option 1 : Mailtrap (Pour les tests - RECOMMANDÉ)

Mailtrap est un service gratuit qui capture tous les emails envoyés pour les tests.

### Étapes :
1. Créez un compte sur https://mailtrap.io (gratuit)
2. Allez dans "Email Testing" > "Inboxes" > "My Inbox"
3. Copiez les identifiants SMTP
4. Modifiez votre fichier `.env` :

```env
MAIL_MAILER=smtp
MAIL_HOST=sandbox.smtp.mailtrap.io
MAIL_PORT=2525
MAIL_USERNAME=votre_username_mailtrap
MAIL_PASSWORD=votre_password_mailtrap
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=noreply@edumanager.com
MAIL_FROM_NAME="EduManager"
```

## Option 2 : Gmail (Pour la production)

### Étapes :
1. Activez la validation en 2 étapes sur votre compte Gmail
2. Générez un "Mot de passe d'application" :
   - Allez sur https://myaccount.google.com/security
   - Cliquez sur "Validation en 2 étapes"
   - En bas, cliquez sur "Mots de passe des applications"
   - Sélectionnez "Autre" et nommez-le "EduManager"
   - Copiez le mot de passe généré (16 caractères)

3. Modifiez votre fichier `.env` :

```env
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=votre.email@gmail.com
MAIL_PASSWORD=votre_mot_de_passe_application
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=votre.email@gmail.com
MAIL_FROM_NAME="EduManager"
```

## Option 3 : Outlook/Hotmail

```env
MAIL_MAILER=smtp
MAIL_HOST=smtp-mail.outlook.com
MAIL_PORT=587
MAIL_USERNAME=votre.email@outlook.com
MAIL_PASSWORD=votre_mot_de_passe
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=votre.email@outlook.com
MAIL_FROM_NAME="EduManager"
```

## Tester l'envoi d'emails

Après avoir configuré le `.env`, testez avec :

```bash
php artisan tinker
```

Puis dans tinker :

```php
Mail::raw('Test email', function ($message) {
    $message->to('test@example.com')
            ->subject('Test EduManager');
});
```

Si vous voyez "null" sans erreur, l'email a été envoyé !

## Vérifier les logs

Les erreurs d'envoi sont enregistrées dans :
```
storage/logs/laravel.log
```

## Important

⚠️ **N'oubliez pas de redémarrer le serveur Laravel après avoir modifié le `.env` !**

```bash
php artisan config:clear
php artisan cache:clear
php artisan serve --host=10.194.231.104 --port=8000
```
