extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_jugarbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://escenas/game_controller/controlador_juego.tscn")
