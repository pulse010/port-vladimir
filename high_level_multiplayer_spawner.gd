extends MultiplayerSpawner

@export var network_player: PackedScene

func _ready() -> void:
	if !multiplayer.is_server(): 
		return
		
	multiplayer.peer_connected.connect(spawn_player)
	spawn_player(multiplayer.get_unique_id())

func spawn_player(id: int) -> void:
	if !multiplayer.is_server(): 
		return
	
	var player: Node = network_player.instantiate()
	player.name = str(id)
	print("Spawning player: ", player.name, " for peer ", id)
	get_node(spawn_path).call_deferred("add_child", player)
