## Poussière en suspension (particules GPU d'ambiance, scène ambient_dust.tscn).
## Un grand rectangle de particules lentes qui suit le joueur : on a l'impression que l'air est
## chargé de poussière dans le métro et les rues. main.gd en crée une dans chaque niveau.
extends GPUParticles2D


## Suit le joueur à chaque image. Les particules déjà émises restent en place dans le monde
## (local_coords = false dans la scène), seule la zone d'apparition bouge.
func _process(_delta: float) -> void:
	var p := get_tree().get_first_node_in_group("player") as Node2D
	if p != null:
		global_position = p.global_position
