extends CharacterBody2D

@export var vie = 100
@export var speed = 450
@onready var animated_sprite = $AnimatedSprite2D

func get_input():
	var input_direction = Input.get_vector("gauche", "droite", "haut", "enbas")
	
	if vie > 0:
		velocity = input_direction * speed
	
		if input_direction != Vector2.ZERO:
			animated_sprite.play("marcher")

			if abs(input_direction.x) > abs(input_direction.y):
				animated_sprite.flip_h = input_direction.x < 0
		else:
			animated_sprite.play("immobile")
		
func recevoir_degats(degat):
	vie -= degat	
	print("vie =", vie)
	
	animated_sprite.modulate = Color(1, 0, 0) 
	
	#Inspiré: https://www.reddit.com/r/godot/comments/13xnogg/timers_in_godot/
	await get_tree().create_timer(0.5).timeout

	animated_sprite.modulate = Color(1, 1, 1)
	
	if vie <= 0:
		mourir()
		
func mourir():
	animated_sprite.play("mourrir")
	print("Le joue est finis")
	#arme.detruireArme()
			
					
func _physics_process(delta):
	get_input()
	move_and_slide()
	
	
