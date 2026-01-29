extends Node2D

signal update_round(round_level)

@onready var spawn_path: Path2D = $EnemySpawnPath
@onready var spawn_timer: Timer = $SpawnTimer
@onready var spawn_location: PathFollow2D = $EnemySpawnPath/SpawnLocation

var enemy
var enemy_spawning: bool
var enemy_scene: PackedScene = preload("res://scenes/enemy.tscn")
var enemy_category: Array = [
	preload("res://resources/blue_enemy.tres"),
	preload("res://resources/green_enemy.tres"),
	preload("res://resources/red_enemy.tres"),
	preload("res://resources/white_enemy.tres")
]
var round_level: int = 0
var enemies_destroyed: int = 0
var total_enemies_destroyed: int = 0

func _on_start(): 
	round_level = 1
	update_round.emit(round_level)
	enemy_spawning = true
	spawn_timer.wait_time = randf_range((1.0 - (round_level * .05)), (2.0 - (round_level * .05)))
	spawn_timer.start()
	
func _on_spawn_timer_timeout() -> void:
	spawn_location.progress_ratio = randf()
	
	enemy = enemy_scene.instantiate().duplicate()
	enemy.enemy_stats = enemy_category.pick_random()
	enemy.position = spawn_location.position
	enemy.player_hit.connect(on_hit)
	enemy.destroyed.connect(on_destroyed)
	get_tree().root.add_child(enemy)
	
	spawn_timer.wait_time = randf_range((1.0 - (round_level * .05)), (2.0 - (round_level * .05)))

# Enemy's signal for player_hit is connected to this function which then calls the player's function for being hit by the enemy
func on_hit(damage, player_area):
	player_area._on_player_hit(damage)

func _on_stop():
	round_level = 0
	enemies_destroyed = 0
	total_enemies_destroyed = 0
	enemy_spawning = true
	spawn_timer.stop()

func on_destroyed(enemy_name):
	enemies_destroyed += 1
	total_enemies_destroyed += 1
	
	if enemies_destroyed >= 5:
		enemies_destroyed = 0
		round_level += 1
		update_round.emit(round_level)
