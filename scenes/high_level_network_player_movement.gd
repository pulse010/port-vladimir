extends CharacterBody2D


const SPEED = 300.0

func _enter_tree() -> void:
	var peer_id := str(name).to_int()
	set_multiplayer_authority(peer_id)


func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority(): 
		return
	
	velocity = Input.get_vector("move_left", "move_right", "move_forward", "move_backward") * SPEED

	move_and_slide()
