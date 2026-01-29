extends Node2D

@onready var player: Area2D = $Player
@onready var enemy_behavior: Node2D = $EnemyBehavior
@onready var start_screen: Control = $CanvasLayer/StartScreen
@onready var game_over: Control = $CanvasLayer/GameOver
@onready var round_label: Label = $CanvasLayer/HUD/round_label

var time_passed: float = 0.0
var game_running: bool = true
var enemies_destroyed: int = 0

var bullet_scene: PackedScene = preload("res://scenes/bullet.tscn")
var bullet_color: Array = [
	preload("res://resources/whitebullet.tres"),
	preload("res://resources/bluebullet.tres"),
	preload("res://resources/greenbullet.tres"),
	preload("res://resources/redbullet.tres")
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_screen.visible = true
	player.spawn_bullet.connect(on_spawn_bullet)	
	player.died.connect(stop_game)
	enemy_behavior.update_round.connect(on_round_update)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !game_running: 
		pass
	else:
		if Input.is_action_just_pressed("quit"):
			get_tree().quit()
		elif Input.is_action_just_pressed("reload"):
			get_tree().reload_current_scene()
			enemy_behavior._on_stop()
		

		
func on_spawn_bullet(direction, color, pos):
	var bullet = bullet_scene.instantiate().duplicate()
	bullet.bullet_stats = bullet_color[color]
	bullet.bullet_direction = direction
	bullet.global_position = pos
	add_child(bullet)

func game_start():
	get_tree().call_group("enemies", "queue_free")
	round_label.visible = true
	player.active = true
	enemy_behavior._on_start()

func _on_button_pressed() -> void:
	start_screen.visible = false
	player.active = true
	game_start()
	
func stop_game():
	enemies_destroyed = enemy_behavior.total_enemies_destroyed
	enemy_behavior._on_stop()
	game_running = false
	player.active = false
	#game_over.update_text(time_passed, enemies_destroyed, )
	game_over.visible = true
	
func _on_restart_pressed():
	get_tree().reload_current_scene()

func on_round_update(round_level):
	round_label.text = "ROUND: " + str(round_level)

func update_time():
	time_passed += 1

#func update_points(enemy_name):
	#pass
