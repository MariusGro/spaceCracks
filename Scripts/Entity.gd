extends CharacterBody2D

## Represents a unit that has a sprite and can be destroyed.
## It is the base template for everything that follows these rules.
class_name Entity

@export var max_health: int = 10
@export var speed: int = 100
@export var damage_color: Color = Color.WHITE
@export var harmful_groups: Dictionary[String, int] = {}

## Should be managed by something else than the entity class itself...
## WARNING: This function has a nondependent copy in the Laser-Script.
@export var death_radius: int = 512
@export var death_radius_tolerance: int = 32

@onready var health_bar: HealthBar = $HealthBar
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var health: int = 1
func _ready() -> void:
	health = max_health
	#print(name + " has " + str(max_health) + " max health.")
	custom_ready_behavior()


func _process(delta: float) -> void:
	if entity_is_in_death_zone():
		defeated()
	update_health_bar()
	custom_process(delta)


func _physics_process(delta: float) -> void:
	move_and_slide()
	custom_physics_process(delta)


## Is called by the default [method Node._ready]-method.
## Used to add content from inheriting classes to the main-loop.
func custom_ready_behavior() -> void:
	pass


## Is called by the default [method Node._process]-method.
## Used to add content from inheriting classes to the main-loop.
func custom_process(_delta: float) -> void:
	pass


## Is called by the default [method Node._physics_process]-method
## Used to add content from inheriting classes to the main-physics-loop.
func custom_physics_process(_delta: float) -> void:
	pass


func entity_is_in_death_zone() -> bool:
	var death_zone: int = death_radius + death_radius_tolerance
	return abs(position.x) > death_zone or abs(position.y) > death_zone


func update_health_bar() -> void:
	if health != max_health:
		health_bar.visible = true
		health_bar.setHealth(health, max_health)
		if health <= 0:
			defeated()
	else:
		health_bar.visible = false


func defeated() -> void:
	queue_free()


## This function was written by AI. It does a flash effect on the calling node.
func flash(times: int, flash_time: float, color: Color) -> void:
	var tween = create_tween()
	tween.set_parallel(false)
	
	for i in times:
		tween.tween_property(
			animated_sprite_2d,
			"modulate",
			color,
			flash_time
		)
		tween.tween_property(
			animated_sprite_2d,
			"modulate",
			Color.WHITE,
			flash_time
		)


## Called automatically when the [Spaceship] loses health inside of the
## [method Spaceship._on_hitbox_area_entered]-method.
func custom_damage_behavior(_damage: int) -> void:
		pass


func _on_hitbox_area_entered(area: Area2D) -> void:
	for damage_type: String in harmful_groups.keys():
		if area.get_parent().is_in_group(damage_type):
			if area.get_parent().is_in_group("Projectile"):
				area.get_parent().queue_free()
			var damage: int = harmful_groups[damage_type]
			health -= damage
			#print(name + " took " + str(damage) + " damage from " + damage_type)
			flash(damage, 0.05, damage_color)
			custom_damage_behavior(damage)
