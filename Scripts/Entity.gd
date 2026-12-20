extends CharacterBody2D

## Represents a unit that has a sprite and can be destroyed.
## It is the base template for everything that follows these rules.
class_name Entity

@onready var health_bar: HealthBar = $HealthBar
