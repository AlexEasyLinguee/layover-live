# Layover Live

Pour les navigants : l'app croise tes escales avec les dates de tes artistes, DJ et humoristes préférés, et te montre où passent tes incontournables.

## Utiliser l'app

1. Ouvre https://alexeasylinguee.github.io/layover-live/ dans Safari ou Chrome sur ton téléphone.
2. Ajoute-la à l'écran d'accueil (Partager › Sur l'écran d'accueil).
3. Onglet **Tastes** : tes artistes (étoile = incontournable), ta base et les villes de ton réseau.
4. Onglet **Roster** : tes escales, à la main ou par import d'un fichier `.ics`.

Tes artistes et tes escales restent sur ton téléphone. Rien de personnel n'est envoyé ni stocké dans ce dépôt.

## D'où viennent les dates

`docs/events.json` est le catalogue partagé. Il est mis à jour par une recherche web hebdomadaire sur les artistes suivis par le groupe. Pour que tes artistes soient recherchés, envoie ta liste à Alexis avec le bouton **Copy my list** (onglet Tastes).

Chaque date a un bouton **Tickets** (page de vente connue) ou **Find tickets** (recherche web sur ce spectacle). Vérifie toujours la date sur le site officiel avant d'acheter.

## Fichiers

- `docs/index.html` : toute l'app (une seule page, sans dépendance).
- `docs/events.json` : le catalogue de dates.
- `docs/manifest.webmanifest`, `docs/icon-*.png` : installation sur l'écran d'accueil.
