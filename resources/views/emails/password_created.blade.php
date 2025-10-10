<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vos identifiants de connexion</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
            color: #333;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
        }
        .container {
            background-color: #f9f9f9;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .header {
            background-color: #4CAF50;
            color: white;
            padding: 20px;
            border-radius: 10px 10px 0 0;
            text-align: center;
        }
        .content {
            background-color: white;
            padding: 30px;
            border-radius: 0 0 10px 10px;
        }
        .credentials {
            background-color: #e3f2fd;
            border-left: 4px solid #2196F3;
            padding: 15px;
            margin: 20px 0;
        }
        .credentials strong {
            color: #1976D2;
        }
        .password {
            font-size: 24px;
            font-weight: bold;
            color: #2196F3;
            letter-spacing: 2px;
        }
        .warning {
            background-color: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 15px;
            margin: 20px 0;
        }
        .footer {
            text-align: center;
            margin-top: 30px;
            color: #666;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎓 EduManager</h1>
            <p>Bienvenue sur la plateforme</p>
        </div>
        
        <div class="content">
            <h2>Bonjour {{ $userName }} 👋</h2>
            
            <p>Votre compte <strong>{{ ucfirst($role) }}</strong> a été créé avec succès sur EduManager.</p>
            
            <p>Voici vos identifiants de connexion :</p>
            
            <div class="credentials">
                <p><strong>📧 Email :</strong><br>
                {{ $userEmail }}</p>
                
                <p><strong>🔑 Mot de passe :</strong><br>
                <span class="password">{{ $password }}</span></p>
                
                <p><strong>👤 Rôle :</strong><br>
                {{ ucfirst($role) }}</p>
            </div>
            
            <div class="warning">
                <p><strong>⚠️ Important :</strong></p>
                <ul>
                    <li>Conservez ce mot de passe en lieu sûr</li>
                    <li>Ne le partagez avec personne</li>
                    <li>Vous pouvez le modifier après votre première connexion</li>
                </ul>
            </div>
            
            <p>Pour vous connecter, rendez-vous sur l'application EduManager et utilisez les identifiants ci-dessus.</p>
            
            <p>Si vous n'êtes pas à l'origine de cette demande, veuillez ignorer cet email ou contacter l'administrateur.</p>
            
            <p>Cordialement,<br>
            <strong>L'équipe EduManager</strong></p>
        </div>
        
        <div class="footer">
            <p>Cet email a été envoyé automatiquement, merci de ne pas y répondre.</p>
            <p>&copy; {{ date('Y') }} EduManager. Tous droits réservés.</p>
        </div>
    </div>
</body>
</html>
