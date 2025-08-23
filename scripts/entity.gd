extends CharacterBody2D
class_name Entity

const MAX_PAST: int = 400
const SPEED_SCALE: float = 2.0

static var player: Player = null: set = set_player
static var is_rewinding: bool = false

var timeline: Array = []

@onready var sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")

func _physics_process(delta: float) -> void:
	if is_rewinding:
		rewind()
	else:
		save_state()

static func set_player(value: Player) -> void:
	player = value
	player.rewinding.connect(on_rewinding)

static func on_rewinding(toggled: bool) -> void:
	is_rewinding = toggled

func rewind() -> void:
	var prev = timeline.pop_back()
	
	position = prev.position
	velocity = prev.velocity
	sprite.set_frame(prev.frame)
	sprite.set_animation(prev.animation)
	sprite.set_flip_h(prev.flip_h)

func save_state() -> void:
	if timeline.size() == MAX_PAST:
		timeline.pop_front()
	
	var new_timeline = { 
		"position": position, 
		"animation": sprite.animation,
		"frame": sprite.frame,
		"flip_h": sprite.flip_h,
		"velocity": velocity,
	}
	
	timeline.append(new_timeline)
