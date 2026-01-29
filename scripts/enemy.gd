class_name Enemy extends Area2D

signal player_hit(enemy_damage, player_area)
signal destroyed(points) # we gave destroyed a parameter for the enemy_name, but i'll do it based off points instead after dict change

@onready var sprite: Sprite2D = $EnemySprite
@onready var cshape: CollisionShape2D = $Hitbox
@export var enemy_stats = enemy_type

# change the name_list array into a dictionary! 
var name_list = [
	"green_enemy",
	"blue_enemy",
	"red_enemy",
	"white_enemy"
]
var Name: String
var speed: float 
var health: float
var damage: float
var target_location: Vector2 = Vector2(320, 320)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Name = enemy_stats.Name
	speed = enemy_stats.speed
	health = enemy_stats.health
	damage = enemy_stats.damage
	sprite.texture = enemy_stats.texture
	
func _physics_process(delta: float) -> void:
	var position_difference = target_location - global_position
	var movement_direction = position_difference.normalized()
	global_position += movement_direction * speed * delta

# Emitting the signal player for when the player's body enters the enemy
func _on_area_entered(area: Area2D) -> void:
	if area is Player:
		player_hit.emit(damage, area)
		queue_free()
	elif area is Bullet:
		area.queue_free()
		hit_by_bullet(area.damage, area.Name, area.type, Name)

func hit_by_bullet(damage, bullet_name, type, enemy_name):
	health -= damage
	print(health)
	if health <= 0:
		queue_free()
		# i want to use dictionary instead for the below, so i need to change the name array above
		for i in name_list:
			if enemy_name == i:
				var points
				print(enemy_name + "destroyed")
				destroyed.emit(points)
		
