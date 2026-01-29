class_name Player extends Area2D

signal spawn_bullet(direction, bullet_color, player_pos)
signal died

@onready var spawn: Marker2D = $SpawnPoint
@onready var cshape: CollisionShape2D = $PlayerCShape

@export var speed: float = 300.0
@export var bullet_rate: float = .25

var active: bool = false
var color_count: int = 0
var screen_size: Vector2
var shoot_direction: Vector2
var shoot_cd: bool = false
var face_direction: Vector2
var health = 100

func _ready() -> void:
	screen_size = get_viewport_rect().size
	global_position = (screen_size/2)
	
func _process(_delta: float) -> void:
	if !active: 
		pass
	else:	
		if Input.is_action_pressed("shoot"):
			if !shoot_cd: 
				shoot_cd = true
				shoot()
				await get_tree().create_timer(bullet_rate).timeout
				shoot_cd = false

		if Input.is_action_just_released("next_color"):
			if color_count == 3:
				color_count = 0
			else:
				color_count += 1

				 
func _physics_process(delta: float) -> void:
	face_direction = Input.get_vector("left", "right", "up", "down").normalized()
	if face_direction != Vector2.ZERO:
		shoot_direction = face_direction
	
func shoot():
	if shoot_direction != Vector2.ZERO:
		spawn_bullet.emit(shoot_direction, color_count, global_position)
	else:
		spawn_bullet.emit(Vector2(1.0, 0.0), color_count, global_position)

func _on_player_hit(damage):
	health -= damage
	if health <= 0:
		died.emit()
