extends Sprite2D

signal llegada
@export var velocidad:=200.0 #cant pixeles per second

# Called when the node enters the scene tree for the first time.
func dirigirse(destino:Vector2) -> void:
	var duracion:=position.distance_to(destino)/velocidad
	var tween:=create_tween()
	tween.tween_property(self,"position",destino,duracion)
	tween.finished.connect(func():llegada.emit())
