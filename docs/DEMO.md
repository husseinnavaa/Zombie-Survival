# Scénario de démonstration

Durée visée : environ 8 minutes. Tâche : #66.

## Avant la démo

- Télécharger `OutbreakSector2D-windows.zip` depuis le Release le plus récent, le décompresser et vérifier que `OutbreakSector2D.exe` se lance.
- Ouvrir sur le navigateur : le dépôt GitHub, l'onglet **Pull requests** (fermées), le tableau **Projects** et la page **Releases**.
- Avoir le son activé.

## 1. Le projet et la méthode (2 min)

1. Tableau Kanban : toutes les tâches de la partie 2, avec leur responsable, jusqu'à la dernière semaine.
2. Onglet **Pull requests**, filtre « Closed » : une PR par tâche, relue par un autre membre, avec « Closes #N ».
3. Montrer une PR fusionnée : les commits sont conservés (fusion sans squash) et l'approbation est visible.
4. Page **Releases** : le Release `partie-2` contient seulement le zip de l'exécutable.

## 2. Le jeu (5 min)

1. **Menu principal** : musique, Options (volume), puis **Nouvelle partie**.
2. **Niveau 1** : lampe torche et vue limitée, tir, rechargement, caisse avec la clé (E), porte, baril explosif, point de sauvegarde, sortie.
3. **Niveau 2** : le Zombie Cracheur (acide qui ralentit), particules et sons.
4. **Niveau 3 (Le Métro)** : la porte de l'arène, le **Boucher** (barre de vie, ondes de choc, rage sous la moitié de sa vie), la sortie qui s'ouvre à sa mort, l'écran de victoire.
5. **Pause** (Échap), puis retour au menu et **Charger partie** pour montrer la sauvegarde.

## 3. Le code (1 min)

- Dossier `scenes/` et `scripts/` : une scène de base pour les zombies, dont héritent le Cracheur et le Boucher.
- Un script pour chaque comportement (`zombie.gd`, `spitter.gd`, `boucher.gd`), commentés.
- `docs/GDD.md` : réalisé et non réalisé.

## Plan B

- Si le jeu ne se lance pas : lancer le projet dans Godot (`project.godot`, touche F5).
- Si le niveau 3 est trop long à atteindre : utiliser « Charger partie » depuis un point de sauvegarde, ou ouvrir `scenes/levels/level_3.tscn` et lancer la scène avec Cmd+R (F6 sous Windows).
