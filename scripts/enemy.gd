extends Entity
class_name Enemy

const SPEED: float = 80
const GRAVITY: int = 460
const JUMP_SPEED: float = 160
const JUMP_CHANCE: int = 100

func _physics_process(delta: float) -> void:
	super(delta)
	
	velocity.y += GRAVITY * delta
	velocity.x = randi_range(-1, 1) * SPEED
	
	if is_on_floor():
		if randi_range(0, JUMP_CHANCE) == JUMP_CHANCE:
			velocity.y -= JUMP_SPEED
	
	move_and_slide()
