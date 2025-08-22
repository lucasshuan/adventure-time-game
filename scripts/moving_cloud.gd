extends ParallaxLayer

const CLOUD_SPEED: float = -7

func _process(delta):
	motion_offset.x += CLOUD_SPEED * delta
