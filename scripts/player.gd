extends Entity
class_name Player

const SPEED: int = 80
const GRAVITY: int = 460
const JUMP_SPEED: int = 160
const ENERGY_INCREASE: float = 20
const ENERGY_COST: float = 20
const MAX_ENERGY: float = 100 

var energy: float = 0

@onready var energy_bar: ProgressBar = get_node("EnergyBar")

signal rewinding(toggled: bool)

func _ready() -> void:
	player = self

func _physics_process(delta: float) -> void:
	super(delta)
	
	if Input.is_action_pressed("rewind") and energy > 0:
		energy_bar.show()
		energy -= ENERGY_COST * delta
		energy_bar.value = energy
		if not is_rewinding:
			rewinding.emit(true)
		return
	elif is_rewinding:
		rewinding.emit(false)
	
	sprite.speed_scale = SPEED_SCALE
	 
	if energy < MAX_ENERGY:
		energy_bar.show()
		energy += ENERGY_INCREASE * delta
		energy_bar.value = energy 
	else:
		energy_bar.hide()
	
	update_velocity(delta)
	update_animation()
	
	move_and_slide()

func update_velocity(delta: float) -> void:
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

func update_animation() -> void:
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
