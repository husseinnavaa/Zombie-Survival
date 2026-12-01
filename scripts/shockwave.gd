## Onde de choc du boss (scène shockwave.tscn).
## Un anneau qui grandit autour du boss. Si l'anneau passe sur le joueur, celui-ci subit des dégâts
## (une seule fois). On l'évite en restant loin du boss. L'anneau est dessiné par code avec _draw().
class_name Shockwave
extends Node2D

## Rayon maximum de l'anneau, en pixels.
@export var max_radius := 190.0
## Durée de l'expansion, en secondes.
@export var duration := 0.8
## Dégâts infligés au joueur.
@export var damage := 18.0

# Temps écoulé depuis la création
var time := 0.0
# Vrai quand le joueur a déjà été touché (pas de dégâts répétés)
var hit := false


## Fait grandir l'anneau, redessine et teste le contact avec le joueur.
func _process(delta: float) -> void:
	time += delta
	if time >= duration:
		queue_free()
		return
	queue_redraw()
	if hit:
		return
	var p := get_tree().get_first_node_in_group("player") as Player
	if p == null or not p.alive:
		return
	# Le joueur est touché quand l'anneau passe sur lui (à 14 pixels près)
	var r := max_radius * time / duration
	if absf(p.global_position.distance_to(global_position) - r) < 14.0:
		hit = true
		p.take_damage(damage)
		p.add_shake(4.0)


## Dessine l'anneau : il devient transparent en grandissant.
func _draw() -> void:
	var t := clampf(time / duration, 0.0, 1.0)
	var r := max_radius * t
	draw_arc(Vector2.ZERO, r, 0.0, TAU, 64, Color(1.0, 0.35, 0.2, 1.0 - t), 6.0)
	draw_arc(Vector2.ZERO, maxf(r - 8.0, 0.0), 0.0, TAU, 64, Color(1.0, 0.7, 0.3, (1.0 - t) * 0.5), 3.0)
