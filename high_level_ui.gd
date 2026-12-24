extends Control


func _on_server_pressed() -> void:
	Highlevelnetworkhandler.start_server()
	print("Server Button Pressed")


func _on_client_pressed() -> void:
	Highlevelnetworkhandler.start_client()
	print("Client Button Pressed")
