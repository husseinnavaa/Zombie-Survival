## Effets sonores du jeu. Classe statique : on l'appelle de n'importe où avec Audio.play("shot").
##
## Chaque son est un fichier .wav du dossier assets/sfx/. Le son est joué par un node temporaire
## (AudioStreamPlayer) ajouté à la racine de l'arbre : il continue même si la scène change ou si le
## jeu est en pause, puis il se supprime tout seul à la fin. Le volume général est réglé par le
## singleton Game (curseur des options), qui agit sur le bus Master.
class_name Audio
extends RefCounted

## Dossier des sons.
const DIR := "res://assets/sfx/"
## Nombre maximum de sons joués en même temps (évite la cacophonie et le travail inutile).
const MAX_VOICES := 24

# Sons déjà chargés (nom -> AudioStream) et nombre de sons en cours
static var cache := {}
static var voices := 0


## Joue le son 'sound' (nom du fichier sans .wav). 'volume_db' règle le volume (0 = normal, valeurs
## négatives = plus faible) et 'pitch_var' ajoute une petite variation de hauteur aléatoire pour que
## deux sons identiques ne sonnent pas pareil.
static func play(sound: String, volume_db := 0.0, pitch_var := 0.08) -> void:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null or voices >= MAX_VOICES:
		return
	if not cache.has(sound):
		cache[sound] = load(DIR + sound + ".wav")
	var stream := cache[sound] as AudioStream
	if stream == null:
		return
	var p := AudioStreamPlayer.new()
	p.stream = stream
	p.volume_db = volume_db
	p.pitch_scale = 1.0 + randf_range(-pitch_var, pitch_var)
	p.process_mode = Node.PROCESS_MODE_ALWAYS
	p.autoplay = true
	voices += 1
	p.finished.connect(Audio._on_finished.bind(p))
	# call_deferred : on peut être en plein calcul de physique ou pendant le _ready d'une scène
	tree.root.add_child.call_deferred(p)


## Un son est terminé : on libère le node et on décompte la voix.
static func _on_finished(p: AudioStreamPlayer) -> void:
	voices -= 1
	p.queue_free()
