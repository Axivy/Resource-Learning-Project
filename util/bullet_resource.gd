extends Resource
class_name bullet_type

@export var Name: String
@export var speed: float
@export var damage: float
@export var type: types
@export var texture: Texture2D

enum types {
	REGULAR,
	HEAVY,
	PIERCING
}
