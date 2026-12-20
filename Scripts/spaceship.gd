extends Entity

class_name Spaceship

const PROJECTILE: PackedScene = preload("uid://cel7ox8tmu8cq")
const EMPTY_PARTICLE: Texture2D = preload("uid://dsp7mh3ehod3a")

@export var fire_interval: float = 1.0
@export var projectile_speed: int = 50
@export var projectile_sprite: Texture2D = EMPTY_PARTICLE
@export var projectile_group: String = "None"
@export var projectile_x_correction: int = 0
@export var projectile_y_correction: int = 0
@export var projectile_direction: Vector2 = Vector2.ZERO

@onready var fire_cooldown: Timer = $"Fire Cooldown"


func custom_ready_behavior() -> void:
	fire_cooldown.wait_time = fire_interval


func fire() -> void:
	var laser: Laser = PROJECTILE.instantiate() as Laser
	laser.setup(
		Vector2(
			position.x + projectile_x_correction,
			position.y + projectile_y_correction
		),
		projectile_direction,
		projectile_speed,
		projectile_group,
		projectile_sprite
	)
	get_parent().add_child(laser)
	
	fire_cooldown.start()
