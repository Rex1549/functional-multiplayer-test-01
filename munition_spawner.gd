extends MultiplayerSpawner

# Constants
const SPAWN_RANDOM := 50.0
@export var bullet_scene:PackedScene = preload("res://bullet.tscn")
var spawn_node:Node


func _ready() -> void:
	spawn_node = get_node(self.spawn_path)


func add_bullet(position:Vector2, direction:Vector2, rotation:float):
	if not multiplayer.is_server():
		return
	
	var bullet : Area2D = bullet_scene.instantiate()

	# Spawn bullet with impulse.
	bullet.init(position, direction, rotation)
	
	spawn_node.add_child(bullet, true)
	print("Bullet spawned by ", multiplayer.get_unique_id())
