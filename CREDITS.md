# Crédits

**Outbreak: Sector 2D** : projet de cours réalisé par Adam Belasfar, El Hussein Navaa et Wael Feki.

## Résumé

Le jeu n'utilise **aucun asset externe** : aucune image, aucun son, aucune musique et aucune police téléchargés ailleurs. Les images, les sons et les musiques ont été créés pour ce projet. Il n'y a donc pas de licence tierce à citer pour les assets, seulement pour les outils ci-dessous.

## Images (dossier `assets/`)

Créées pour le jeu (petites textures et masques de lumière générés par code). Le reste des visuels (joueur, zombies, boss, décor, objets, effets) est dessiné directement dans les scènes Godot avec des polygones (`Polygon2D`), sans fichier image.

| Fichier | Rôle | Origine |
|---|---|---|
| `assets/floor.png` | texture du sol | créée pour le jeu |
| `assets/street.png` | texture de la rue | créée pour le jeu |
| `assets/wall.png` | texture des murs | créée pour le jeu |
| `assets/light_radial.png` | masque de lumière circulaire (feux, lampes, explosions) | créé pour le jeu |
| `assets/light_cone.png` | masque de lumière en cône (lampe torche) | créé pour le jeu |

## Effets sonores (dossier `assets/sfx/`)

16 sons mono, 44,1 kHz, générés par synthèse numérique pour ce projet (script Python avec NumPy et SciPy). Aucun échantillon enregistré ou téléchargé.

`shot`, `reload`, `melee`, `hit`, `zombie_death`, `zombie_growl`, `zombie_attack`, `hurt`, `player_death`, `pickup`, `spit`, `slam`, `explosion`, `door`, `checkpoint`, `ricochet` (tous en `.wav`).

## Musiques (dossier `assets/music/`)

5 boucles en `.ogg`, générées par synthèse numérique pour ce projet (script Python, encodage Vorbis avec FFmpeg). Aucune musique téléchargée.

| Fichier | Utilisation |
|---|---|
| `menu.ogg` | menu principal |
| `level1.ogg` | niveau 1 : La Banlieue |
| `level2.ogg` | niveau 2 : Le Centre-Ville |
| `level3.ogg` | niveau 3 : Le Métro |
| `boss.ogg` | combat contre Le Boucher |

## Polices

Police par défaut de Godot (aucune police ajoutée au projet).

## Outils et logiciels

| Outil | Utilisation | Licence |
|---|---|---|
| [Godot Engine](https://godotengine.org) 4.7 | moteur de jeu, éditeur, export Windows | MIT |
| GDScript | langage du jeu | (inclus dans Godot) |
| Python, NumPy, SciPy | génération des sons et des musiques | PSF / BSD |
| FFmpeg (libvorbis) | encodage des musiques en `.ogg` | LGPL / BSD |
| Git et GitHub | versions, branches, pull requests, Releases | |

## Inspirations

Project Zomboid, Hotline Miami et Dead Cells : références d'ambiance et de rythme. Aucun élément de ces jeux n'est repris.
