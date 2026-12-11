## Zombie cracheur (scène zombie_spitter.tscn).
##
## Hérite de Zombie (même machine à états, même perception). Il ne frappe pas au corps à corps :
## il reste à distance et crache de l'acide (scène acid.tscn) qui blesse et RALENTIT le joueur.
## Quand le joueur s'approche trop, il recule.
class_name Spitter
extends Zombie

## Scène du projectile d'acide.
@export var acid_scene: PackedScene
## Distance que le cracheur essaie de garder avec le joueur, en pixels.
@export var preferred_distance := 170.0
## Distance maximale à laquelle il crache.
@export var spit_range := 300.0
## Secondes entre deux crachats.
@export var spit_delay := 2.2

# Compte à rebours avant le prochain crachat (le premier arrive après 1,2 s)
var spit_cooldown := 1.2


## Remplace le déplacement voulu par la machine à états (voir Zombie._modify_velocity).
## S'il voit le joueur : il recule si on est trop près, s'arrête et crache à bonne distance,
## et sinon il avance normalement.
func _modify_velocity(move_vel: Vector2, d: float, sees: bool, to_p: Vector2, delta: float) -> Vector2:
	spit_cooldown -= delta
	if state == State.DEAD or not sees:
		return move_vel
	var dir := to_p.normalized()
	# Il regarde toujours le joueur quand il le voit
	face = dir
	if d < preferred_distance * 0.7:
		# Trop près : il recule
		return -dir * speed
	if d < spit_range:
		# À bonne distance : il s'arrête et crache quand le délai est écoulé
		if spit_cooldown <= 0.0:
			spit_cooldown = spit_delay
			_spit(dir)
		return Vector2.ZERO
	return move_vel


## Crée un projectile d'acide qui part de la bouche du zombie, dans la direction donnée.
func _spit(dir: Vector2) -> void:
	if acid_scene == null:
		return
	Audio.play("spit", -4.0)
	var acid := acid_scene.instantiate() as Acid
	acid.position = global_position + dir * 14.0
	acid.direction = dir
	# call_deferred : l'ajout se fait à la fin de l'image, hors du calcul de physique
	get_parent().add_child.call_deferred(acid)
