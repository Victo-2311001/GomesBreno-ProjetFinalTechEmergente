extends CharacterBody2D

@onready var personnage = $"../../Joueur/player"
@onready var animated_sprite = $AnimatedSprite2D
@onready var maison = $"../../Maison"

var typeEnnemi
var vitesse = 200
var degat = 10
var vie = 0

# --- Cooldown d'attaque ---
var cooldown_attaque = 1.0  # secondes entre deux attaques
var temps_depuis_attaque = 0.0

func _ready():
	
	match name.to_lower():
		"sprinteur":
			typeEnnemi = "sprinteur"
		"chasseur":
			typeEnnemi = "chasseur"
			
	if typeEnnemi == "sprinteur" and maison:
		vie= 20
	elif typeEnnemi == "chasseur" and personnage:
		vie = 30

func _physics_process(delta):
	
	temps_depuis_attaque += delta
	var direction = Vector2.ZERO
	
	
	if typeEnnemi == "sprinteur" and maison:
		direction = (maison.global_position - global_position).normalized()
	elif typeEnnemi == "chasseur" and personnage:
		direction = (personnage.global_position - global_position).normalized()
			
	velocity = direction * vitesse
	move_and_slide()	

	#Animation
	if velocity.length() > 0:
		animated_sprite.play("marcher")
		if abs(direction.x) > abs(direction.y):
			animated_sprite.flip_h = direction.x < 0
			
	#Inspiré de https://forum.godotengine.org/t/find-distance-between-two-points/6958
	if global_position.distance_to(personnage.global_position) < 150 and temps_depuis_attaque >= cooldown_attaque:
		personnage.recevoir_degats(degat)
		temps_depuis_attaque = 0.0
		

func recevoir_degats(degat):
	vie -= degat
	print("Vie ennemi =", vie)
	
	animated_sprite.modulate = Color(1, 0, 0) 
	
	#Inspiré: https://www.reddit.com/r/godot/comments/13xnogg/timers_in_godot/
	await get_tree().create_timer(0.5).timeout

	animated_sprite.modulate = Color(1, 1, 1)
	
	if vie <= 0:
		mourir()

func mourir():
	animated_sprite.play("mourrir")
	#https://forum.godotengine.org/t/how-do-i-wait-for-an-animated-sprite-to-finish-its-animation/5440/2
	#await animated_sprite.animation_finished("mourrir")
	queue_free()
