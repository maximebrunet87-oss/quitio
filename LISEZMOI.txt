QUITTANCES DE LOYER - VERSION APPLICATION WEB (PWA)

1. METTRE EN LIGNE (une seule fois, par vous)
   - Dézippez ce dossier.
   - Déposez son contenu sur un hébergement gratuit, par exemple :
     Netlify Drop (app.netlify.com/drop), GitHub Pages ou Cloudflare Pages.
   - Vous obtenez un lien en https:// à envoyer à vos proches.
   - Vérifiez sur le site choisi si un compte gratuit est nécessaire
     pour que le site reste en ligne.

2. INSTALLER SUR IPHONE (par chaque proche)
   - Ouvrir le lien dans Safari.
   - Bouton Partager, puis « Sur l'écran d'accueil », puis Ajouter.
   - Utiliser ensuite uniquement l'icône de l'écran d'accueil :
     les données de Safari et celles de l'icône sont séparées.

3. INSTALLER SUR ANDROID
   - Ouvrir le lien dans Chrome, menu, « Installer l'application ».

4. DONNEES ET SAUVEGARDE
   - Les données restent sur l'appareil de chacun, rien n'est envoyé à un serveur.
   - Onglet Profil > « Exporter une sauvegarde » à faire régulièrement.
   - Changement de téléphone : importer la sauvegarde dans le même onglet.

5. METTRE A JOUR
   - Remplacez les fichiers sur l'hébergement. L'application se met à jour
     à la deuxième ouverture, avec une connexion.

6. COMPTES AVEC ADRESSE E-MAIL (SUPABASE) - FACULTATIF
   Sans cette étape, l'application fonctionne comme avant (données sur l'appareil).
   a) Créez un compte gratuit sur supabase.com, puis « New project ».
      Choisissez une région en Europe (ex. Frankfurt ou Paris) et notez le mot de passe de la base.
   b) Menu « SQL Editor » > New query : collez le contenu de supabase-installation.sql > Run.
   c) Menu « Project Settings » > « API » : copiez « Project URL » et la clé « anon public »
      (ou « publishable »). Ne copiez JAMAIS la clé « service_role ».
   d) Ouvrez le fichier config.js, collez ces deux valeurs entre les guillemets, enregistrez.
      Sur GitHub : fichier config.js > icône crayon > modifier > Commit changes.
   e) Menu « Authentication » > « URL Configuration » :
      - Site URL : l'adresse de votre site (ex. https://votrenom.github.io/quittances/)
      - Redirect URLs : la même adresse.
   f) Menu « Authentication » > « Sign In / Providers » > Email : pour des essais entre proches,
      désactivez « Confirm email » (l'envoi d'e-mails par défaut de Supabase est limité à
      quelques messages par heure, ce qui bloquerait les inscriptions et les mots de passe oubliés).
      Pour un usage plus large, configurez un service d'envoi (SMTP) dans « Authentication > SMTP Settings ».
   Ensuite chaque proche crée son compte dans l'application. Ses données sont synchronisées entre
   ses appareils et invisibles pour les autres comptes.
   Remarque : comme administrateur du projet Supabase, vous avez techniquement accès aux données
   enregistrées (noms, adresses de locataires). Informez vos proches et ne les utilisez pas.
