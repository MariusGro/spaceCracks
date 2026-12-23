extends CharacterBody2D

class_name Laser

var speed: int = 500

## Should be managed by something else than the entity class itself...
## WARNING: This function has a nondependent copy in the Entity-Script.
@export var death_radius: int = 512
@export var death_radius_tolerance: int = 32

func setup(pos: Vector2, direction: Vector2, sp: int, group: String, sprite: Texture2D) -> void:
	self.position = pos
	self.speed = sp
	self.add_to_group(group)
	$Sprite.texture = sprite
	self.velocity = Vector2(direction.x * speed, direction.y * speed)


func _physics_process(_delta: float) -> void:
	if laser_is_in_death_zone():
		queue_free()
	move_and_slide()


func laser_is_in_death_zone() -> bool:
	var death_zone: int = death_radius + death_radius_tolerance
	return abs(position.x) > death_zone or abs(position.y) > death_zone


func setSprite(tex: Texture2D) -> void:
	$Sprite.texture = tex
