extends CanvasLayer

#creo una señal que me va a servir para interactuar dps
signal flecha_presionada(direccion:int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%btn_izq.pressed.connect(func(): flecha_presionada.emit(-1))
	%btn_der.pressed.connect(func(): flecha_presionada.emit(1))
