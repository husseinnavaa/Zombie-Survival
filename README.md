# Outbreak: Sector 2D

Jeu d'action et de survie **top-down 2D** contre des zombies, réalisé avec **Godot 4.7** (GDScript).
Trois niveaux, un boss final, des menus, des effets visuels, des effets sonores et de la musique.

## Jouer (Windows)

1. Ouvrir la page **Releases** du dépôt et télécharger `OutbreakSector2D-windows.zip` dans le Release le plus récent (`partie-2`).
2. Décompresser le fichier zip.
3. Double-cliquer sur `OutbreakSector2D.exe`.

Aucune installation n'est nécessaire. Si Windows affiche « Windows a protégé votre ordinateur » (SmartScreen), cliquer sur **Informations complémentaires**, puis sur **Exécuter quand même** : le jeu n'est simplement pas signé numériquement.

## Contrôles

| Action | Touche |
|---|---|
| Déplacement | W A S D ou flèches |
| Viser | Souris |
| Tirer | Clic gauche (corps à corps si plus aucune munition) |
| Corps à corps | Clic droit |
| Courir | Maj (consomme l'endurance) |
| S'accroupir | Ctrl ou C (les zombies te repèrent de moins loin) |
| Interagir | E (caisses, portes) |
| Recharger | R |
| Lampe torche | F |
| Pause | Échap |

## Le jeu

- **Niveau 1 : La Banlieue.** Trouver la clé dans une caisse, ouvrir la porte, atteindre la sortie.
- **Niveau 2.** Nouvelle carte, plus de zombies et le **Zombie Cracheur**, qui crache de l'acide ralentissant le joueur.
- **Niveau 3 : Le Métro.** Traverser la station, trouver la clé, ouvrir la porte de l'arène et vaincre **Le Boucher**. La sortie reste verrouillée tant que le boss n'est pas mort.
- **Zombies :** Marcheur, Coureur, Cracheur et le boss (machine à états IDLE / CHASE / ATTACK / DEAD).
- **Ambiance :** vue limitée (lampe torche, ombres dynamiques), particules (sang, étincelles, braises, fumée, poussière), effets sonores et une musique par niveau, avec un thème spécial pour le boss.
- **Progression :** points de sauvegarde, sauvegarde de la partie (Charger partie), menu principal, pause, game over et options (volume, plein écran).

## Lancer le projet depuis Godot

1. Installer **Godot 4.7** (version standard, pas .NET).
2. Cloner le dépôt, puis dans Godot : *Importer* et choisir `project.godot`.
3. Appuyer sur **F5** (le renderer « Compatibilité » est utilisé).

## Structure du dépôt

- `scenes/` : niveaux (`levels/`), ennemis (`enemies/`), joueur (`player/`), objets (`props/`), effets (`effects/`) et interface (`ui/`).
- `scripts/` : le code GDScript, commenté ; `game.gd` (singleton : niveaux, sauvegarde, options, musique), `main.gd` (logique d'un niveau), `player.gd`, `zombie.gd`, `spitter.gd`, `boucher.gd`, `audio.gd`, `hud.gd`...
- `assets/` : textures, effets sonores (`sfx/`) et musiques (`music/`).
- `docs/GDD.md` : le document de conception du jeu.
- `CREDITS.md` : crédits, origine et licence de tous les assets (images, sons, musiques) et outils.

## Équipe et méthode de travail

Projet de cours réalisé par une équipe de trois personnes. Le travail est organisé avec un tableau Kanban (issues et projet GitHub). Chaque tâche est faite sur sa **branche**, intégrée par une **pull request** relue par un autre membre de l'équipe, puis fusionnée **sans squash** pour garder tous les commits. Les Releases contiennent seulement l'exécutable du jeu.
