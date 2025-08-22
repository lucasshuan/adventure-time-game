extends CharacterBody2D

const SPEED: int = 80
const GRAVITY: int = 460
const JUMP_SPEED: int = 160
const ENERGY_INCREASE: float = 20
const ENERGY_COST: float = 20
const MAX_ENERGY: float = 100
const MAX_PAST: int = 400
const SPEED_SCALE: float = 2.0 

var past: Array = []

@onready var sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")
@onready var energy_bar: ProgressBar = get_node("EnergyBar")

func _physics_process(delta):
	if Input.is_action_pressed("rewind") and energy_bar.value > 0:
		energy_bar.show()
		rewind(delta)
		return
	
	sprite.speed_scale = SPEED_SCALE
	
	if energy_bar.value < MAX_ENERGY:
		energy_bar.show()
		energy_bar.value += ENERGY_INCREASE * delta
	else:
		energy_bar.hide()
	
	save_position()
	
	velocity.y += GRAVITY * delta
	
	if Input.is_action_pressed("right"):
		sprite.flip_h = false
		velocity.x = SPEED
	elif Input.is_action_pressed("left"):
		sprite.flip_h = true
		velocity.x = -SPEED
	else:
		velocity.x = 0
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -JUMP_SPEED
	
	if is_on_floor():
		if velocity.x != 0:
			sprite.play("walk")
		else:
			sprite.play("idle")
	else: 
		if velocity.y > 0:
			sprite.play("fall")
		else:
			sprite.play("jump")
	
	move_and_slide()

func rewind(delta):
	sprite.speed_scale = -3.0
	
	energy_bar.value -= ENERGY_COST * delta
	
	var prev = past.pop_back()
	
	position = prev.position
	velocity = prev.velocity
	sprite.set_animation(prev.animation)
	sprite.set_flip_h(prev.flip_h)

func save_position():
	if past.size() == MAX_PAST:
		past.pop_front()
	
	past.append({ 
		"position": position, 
		"animation": sprite.animation, 
		"flip_h": sprite.flip_h,
		"velocity": velocity,
	})
