class_name Bullet extends Area2D

@onready var bullet_sprite = $Sprite2D
@onready var bullet_cshape = $CollisionShape2D
@export var bullet_stats: bullet_type

var Name: String
var speed: float
var damage: float
var type
var bullet_direction: Vector2
var velocity

func _ready() -> void:
	Name = bullet_stats.Name
	speed = bullet_stats.speed
	damage = bullet_stats.damage
	type = bullet_stats.type
	bullet_sprite.texture = bullet_stats.texture

func _physics_process(delta: float) -> void:
	velocity = bullet_stats.speed * bullet_direction
	global_position += velocity * delta 
	
# Frees node upon screen exit
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
