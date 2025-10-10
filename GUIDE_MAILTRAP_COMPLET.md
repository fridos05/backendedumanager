# Guide Complet - Configuration Mailtrap pour EduManager

## 🎯 Objectif
- **Expéditeur** : fridosegbohou@gmail.com (affiché comme "De:")
- **Destinataires** : Les emails des utilisateurs créés (élèves, enseignants, témoins)
- **Contenu** : Mot de passe généré automatiquement

## 📋 Étapes de Configuration

### 1. Connexion à Mailtrap
1. Allez sur : https://mailtrap.io
2. Connectez-vous avec votre compte

### 2. Accédez à Email Testing (Sandbox)
1. Dans le menu de gauche, cliquez sur **"Email Testing"**
2. Cliquez sur **"Inboxes"**
3. Vous verrez "My Inbox" (ou créez-en une nouvelle)

### 3. Obtenez les Identifiants SMTP
1. Cliquez sur **"My Inbox"**
2. Vous verrez une section **"SMTP Settings"** ou **"Integrations"**
3. Dans le dropdown, sélectionnez **"Laravel 7+"**
4. Vous verrez quelque chose comme :

```
MAIL_MAILER=smtp
MAIL_HOST=sandbox.smtp.mailtrap.io
MAIL_PORT=2525
MAIL_USERNAME=abc123def456
MAIL_PASSWORD=xyz789ghi012
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=hello@example.com
MAIL_FROM_NAME="${APP_NAME}"
```

### 4. Copiez les Identifiants
Notez ces 2 valeurs importantes :
- **MAIL_USERNAME** : (un code alphanumérique)
- **MAIL_PASSWORD** : (un autre code alphanumérique)

### 5. Mettez à Jour votre .env
Ouvrez le fichier `.env` à la racine de votre projet Laravel et modifiez :

```env
MAIL_MAILER=smtp
MAIL_HOST=sandbox.smtp.mailtrap.io
MAIL_PORT=2525
MAIL_USERNAME=COLLEZ_VOTRE_USERNAME_ICI
MAIL_PASSWORD=COLLEZ_VOTRE_PASSWORD_ICI
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=fridosegbohou@gmail.com
MAIL_FROM_NAME="EduManager"
```

⚠️ **IMPORTANT** : 
- Remplacez `MAIL_USERNAME` et `MAIL_PASSWORD` par VOS valeurs
- Gardez `MAIL_FROM_ADDRESS=fridosegbohou@gmail.com`

### 6. Nettoyez le Cache Laravel
Ouvrez un terminal dans le dossier du projet et exécutez :

```bash
php artisan config:clear
php artisan cache:clear
```

### 7. Testez l'Envoi
```bash
php artisan test:email philippecoderpro@gmail.com
```

Vous devriez voir :
```
✅ Email envoyé avec succès!
📧 Vérifiez Mailtrap: https://mailtrap.io
```

### 8. Vérifiez sur Mailtrap
1. Retournez sur https://mailtrap.io
2. Allez dans "Email Testing" > "Inboxes" > "My Inbox"
3. Vous verrez l'email avec :
   - **De** : fridosegbohou@gmail.com
   - **À** : philippecoderpro@gmail.com
   - **Sujet** : Vos identifiants de connexion - EduManager
   - **Contenu** : Le mot de passe généré

## ✅ Comment ça Fonctionne

### Avec Email Testing (Sandbox) :
- ✅ **Tous les emails sont capturés** par Mailtrap
- ✅ **Aucun email réel n'est envoyé**
- ✅ **Vous pouvez utiliser N'IMPORTE QUEL email** comme FROM
- ✅ **Parfait pour les tests**

### Dans votre Application :
1. Un parent crée un élève avec l'email : `jean.dupont@example.com`
2. Le système génère le mot de passe : `dupont1234`
3. Un email est envoyé **DE** : `fridosegbohou@gmail.com` **À** : `jean.dupont@example.com`
4. L'email contient le mot de passe `dupont1234`
5. L'email est capturé par Mailtrap (visible sur https://mailtrap.io)

## 🔍 Dépannage

### Si l'email n'est pas envoyé :
1. Vérifiez que les identifiants SMTP sont corrects
2. Vérifiez que vous utilisez **Email Testing** (pas Email Sending)
3. Vérifiez les logs : `storage/logs/laravel.log`
4. Exécutez : `php artisan config:clear`

### Si vous voyez "domain not allowed" :
- Vous utilisez probablement les identifiants de "Email Sending" au lieu de "Email Testing"
- Retournez à l'étape 2 et assurez-vous d'être dans "Email Testing"

## 📧 Résultat Final

Quand vous créez un utilisateur dans l'app :
- ✅ Dialog affiche le mot de passe
- ✅ Email envoyé automatiquement
- ✅ Visible sur Mailtrap
- ✅ L'utilisateur peut se connecter avec le mot de passe reçu
