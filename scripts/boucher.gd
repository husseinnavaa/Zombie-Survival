## Le Boucher : boss de fin du niveau 3 (scène boucher.tscn).
##
## Hérite de Zombie : il poursuit le joueur et frappe au corps à corps, mais il est beaucoup plus
## massif et résistant. Toutes les quelques secondes il frappe le sol de son hachoir et envoie une
## ONDE DE CHOC (scène shockwave.tscn) : il faut rester loin ou l'éviter. Sous la moitié de ses
## points de vie il entre en rage : il va plus vite et frappe le sol plus souvent.
class_name Boucher
extends Zombie

## Émis quand ses points de vie changent (main.gd s'en sert pour la barre de vie du boss).
signal health_changed(hp: float, max_hp: float)

## Scène de l'onde de choc.
@export var shockwave_scene: PackedScene
## Distance maximale à laquelle il déclenche une onde de choc.
@export var slam_range := 300.0

# Temps avant la prochaine onde de choc (la première arrive après 3 s)
var wave_cooldown := 3.0
# Temps restant de la préparation du coup (le boss s'arrête et rougit pour prévenir le joueur)
var slam_time := 0.0
# Vrai quand le boss est enragé (moins de la moitié de sa vie)
var enraged := false


## Initialise comme un zombie normal, puis s'ajoute au groupe 'boss' et annonce sa vie au HUD.
func _ready() -> void:
	super._ready()
	add_to_group("boss")
	health_changed.emit(hp, max_hp)


## Gère la rage et l'onde de choc. Pendant la préparation du coup, le boss ne bouge plus.
func _modify_velocity(move_vel: Vector2, d: float, sees: bool, _to_p: Vector2, delta: float) -> Vector2:
	if state == State.DEAD:
		return move_vel
	wave_cooldown -= delta

	# Rage : à moins de 50 % de vie, il accélère
	if not enraged and hp < max_hp * 0.5:
		enraged = true
		speed *= 1.35
		player.add_shake(5.0)

	# Si l'onde est prête et que le joueur est à portée, il commence à préparer son coup (0,6 s)
	if slam_time <= 0.0 and wave_cooldown <= 0.0 and sees and d < slam_range:
		slam_time = 0.6

	if slam_time > 0.0:
		slam_time -= delta
		# Il rougit pour prévenir le joueur
		visual.modulate = Color(1.7, 0.6, 0.6)
		if slam_time <= 0.0:
			visual.modulate = Color.WHITE
			_slam()
		return Vector2.ZERO
	return move_vel


## Frappe le sol : crée l'onde de choc et secoue la caméra.
func _slam() -> void:
	wave_cooldown = 2.2 if enraged else 3.5
	Audio.play("slam", 0.0, 0.03)
	player.add_shake(6.0)
	if shockwave_scene == null:
		return
	var wave := shockwave_scene.instantiate() as Node2D
	wave.position = global_position
	get_parent().add_child.call_deferred(wave)


## Comme un zombie normal, puis prévient le HUD de sa nouvelle vie.
func take_damage(amount: float, dir: Vector2 = Vector2.ZERO) -> void:
	super.take_damage(amount, dir)
	health_changed.emit(maxf(hp, 0.0), max_hp)
