## Projectile d'acide craché par le zombie cracheur (scène acid.tscn, un Area2D).
## Il avance en ligne droite. Au contact du joueur : dégâts et ralentissement. Un mur l'arrête.
class_name Acid
extends Area2D

## Vitesse en pixels par seconde (plus lente qu'une balle : on peut l'esquiver).
@export var speed := 230.0
## Dégâts infligés au joueur.
@export var damage := 7.0
## Durée du ralentissement du joueur, en secondes.
@export var slow_seconds := 2.5
## Durée de vie maximale du projectile, en secondes.
@export var lifetime := 2.2

# Direction du tir : assignée par le cracheur à la création
var direction := Vector2.RIGHT


## Branche la détection de contact et programme la disparition après 'lifetime' secondes.
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(lifetime).timeout.connect(queue_free)


## Fait avancer le projectile à vitesse constante.
func _physics_process(delta: float) -> void:
	position += direction * speed * delta


## Au contact du joueur : dégâts + ralentissement. Les zombies sont ignorés ; tout le reste (murs...)
## arrête simplement le projectile.
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("zombies"):
		return
	if body.is_in_group("player"):
		var p := body as Player
		p.take_damage(damage)
		p.apply_slow(slow_seconds)
	queue_free()
