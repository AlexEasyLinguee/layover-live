# Layover Live

Pour les navigants : l'app croise tes escales avec les dates de tes artistes, DJ et humoristes préférés, et te montre où passent tes incontournables.

## Utiliser l'app

1. Ouvre https://alexeasylinguee.github.io/layover-live/ dans Safari ou Chrome sur ton téléphone.
2. Ajoute-la à l'écran d'accueil (Partager › Sur l'écran d'accueil).
3. Onglet **Tastes** : tes artistes (étoile = incontournable), ta base et les villes de ton réseau.
4. Onglet **Roster** : tes escales, à la main ou par import d'un fichier `.ics`.

Sans compte, tes artistes et tes escales restent sur ton téléphone. Avec un compte (touche **This device** en haut à droite, puis ton e-mail et le code reçu), ton profil est enregistré sur le serveur et te suit sur tous tes appareils ; tu peux tout supprimer à tout moment (**Delete my account**). Rien de personnel n'est stocké dans ce dépôt.

## D'où viennent les dates

`docs/events.json` est le catalogue partagé. Il est mis à jour par une recherche web hebdomadaire sur les artistes suivis par le groupe. Pour que tes artistes soient recherchés, envoie ta liste à Alexis avec le bouton **Copy my list** (onglet Tastes).

Chaque date a un bouton **Tickets** (page de vente connue) ou **Find tickets** (recherche web sur ce spectacle). Vérifie toujours la date sur le site officiel avant d'acheter.

## Fichiers

- `docs/index.html` : toute l'app (une seule page ; seule la bibliothèque Supabase est chargée, pour les comptes).
- `supabase/` : le SQL du serveur (tables et règles d'accès), à coller dans l'éditeur SQL de Supabase. Aucune clé secrète : seule la clé publique figure dans la page.
- `docs/events.json` : le catalogue de dates.
- `docs/manifest.webmanifest`, `docs/icon-*.png` : installation sur l'écran d'accueil.
