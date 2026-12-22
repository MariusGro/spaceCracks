extends Entity

## Obstacles the player can destroy to get resources (not implemented yet).
class_name Asteroid

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite

func custom_ready_behavior() -> void:
	animated_sprite.frame = randi_range(0, 15)
