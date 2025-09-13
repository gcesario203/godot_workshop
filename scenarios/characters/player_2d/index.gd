class_name Player2D extends CharacterBody2D

const GRAVITY : float = 1000.0

@export var speed: float = 75.0

@export var jump_heigth: float = 250.0

@onready var sprite = $AnimatedSprite2D

func get_state():
	if not is_on_floor():
		if velocity.y < 0:
			return "jump"
			
		if velocity.y > 0:
			return "fall"
			
	if(velocity.x != 0):
		return "walk"
		
	return "default"
	
# Função principal contendo o delta diferenciado por FPS
func _process(delta: float) -> void:
	var horizontal_input = Input.get_axis("LEFT", "RIGHT")
	
	velocity.x = horizontal_input * speed
	
	sprite.play(get_state())
	
	if horizontal_input != 0:
		sprite.flip_h = horizontal_input < 0
	
	if Input.is_action_just_pressed("JUMP") and is_on_floor():
		velocity.y -= jump_heigth
		
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	elif velocity.y > 0:
		velocity.y = 0
		
	move_and_slide()
