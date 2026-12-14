# Tests et équilibrage (partie 2)

Tests manuels faits en jouant les trois niveaux du début à la fin, sur Mac avec Godot 4.7 (Cmd+B) et avec l'exécutable exporté.

- **Testeur :** Adam Belasfar
- **Date :** 14 décembre 2026
- **Tâche :** #63

## Liste de vérification


### Menus et options
- [x] Le menu principal s'affiche avec la musique du menu
- [x] « Nouvelle partie » lance le niveau 1
- [x] « Charger partie » est grisé sans sauvegarde, et reprend au dernier point après une sauvegarde
- [x] Options : le curseur de volume change musique et effets ; le plein écran fonctionne
- [x] Crédits : s'ouvrent et se ferment
- [x] Pause (Échap) : Reprendre, Options et retour au menu fonctionnent
- [x] Game Over : « Recommencer » reprend au dernier point de sauvegarde

### Joueur
- [x] Déplacement, course (endurance), accroupi
- [x] Tir, rechargement, corps à corps
- [x] Lampe torche (F)
- [x] Interaction (E) : caisses et porte
- [x] Les trousses de soins et les munitions se ramassent

### Niveau 1
- [x] La clé se trouve dans une caisse, la porte s'ouvre avec la clé
- [x] Les zombies marcheurs et coureurs poursuivent et attaquent
- [x] Les barils explosent et blessent
- [x] Les points de sauvegarde s'activent
- [x] La sortie mène au niveau 2

### Niveau 2
- [x] Le Zombie Cracheur crache de l'acide qui ralentit
- [x] Le niveau peut être terminé (clé, porte, sortie)
- [x] La vie et les munitions sont conservées au passage au niveau 3

### Niveau 3
- [x] La porte de l'arène s'ouvre avec la clé
- [x] Le Boucher apparaît, sa barre de vie s'affiche, la musique de combat démarre
- [x] Les ondes de choc blessent le joueur et peuvent être évitées
- [x] Le boss passe en rage sous la moitié de sa vie
- [x] La sortie reste verrouillée tant que le boss est vivant
- [x] Après sa mort, la sortie s'ouvre et l'écran de victoire s'affiche

### Effets
- [x] Particules : étincelles sur les murs, sang, braises et fumée, poussière
- [x] Effets sonores : tir, rechargement, zombies, explosion, porte
- [x] Musique : un thème par niveau, la musique du boss, retour au thème du niveau après sa mort

