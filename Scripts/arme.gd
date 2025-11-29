extends Node2D

const BALLE = preload("res://Armes/balle.tscn")
@onready var canon: Marker2D = $Marker2D
@onready var feu: Sprite2D = $Marker2D/SpriteCanon

func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	
	if get_global_mouse_position().x < global_position.x:
		scale.y = -0.5
	else:
		scale.y = 0.5
		
	if Input.is_action_just_pressed("tirer"):
		var balle = BALLE.instantiate()
		get_tree().root.add_child(balle)
		balle.global_position = canon.global_position
		balle.rotation = rotation 
		
		feu.visible = true
		await get_tree().create_timer(0.1).timeout
		feu.visible = false
	
