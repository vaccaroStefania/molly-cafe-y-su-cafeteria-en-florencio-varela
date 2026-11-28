extends Node2D

@export var zonas: Array[Node2D]=[]

@export var escena_cliente: PackedScene
@onready var puntos:Array=$puntos_cliente.get_children()
@export var tiempo_aparicion := 5.0  # segundos entre clientes
@export var tiempo_espera_pedido:= 60.0 

var indice_actual := 0 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	zonas.assign($zonas.get_children())
	if zonas.is_empty():
		push_error("El nodo 'zonas' no tiene hijos")
		return
	$ui.flecha_presionada.connect(moverse)
	_mostrar(indice_actual)
	
	$Timer.wait_time = tiempo_aparicion
	$Timer.start()
	
	
	
func moverse(direccion:int)-> void:
	indice_actual=posmod(indice_actual+direccion,zonas.size())
	_mostrar(indice_actual)

func _mostrar(indice:int)->void:
	for i in zonas.size():
		var activa := i == indice
		zonas[i].visible = activa
		zonas[i].process_mode = PROCESS_MODE_INHERIT if activa else PROCESS_MODE_DISABLED
#timer del cliente
func _on_timer_timeout() -> void:
	$Timer.stop() #hasta que el cliente se vaya
	var nuevo_cliente = escena_cliente.instantiate()
	add_child(nuevo_cliente)
	recorrer_puntos(nuevo_cliente)

func recorrer_puntos(nuevo_cliente) -> void:
#cod del movimiento del cliente
	nuevo_cliente.global_position=puntos[0].global_position
	for i in range(1,puntos.size()):
		nuevo_cliente.dirigirse(puntos[i].global_position)
		await nuevo_cliente.llegada #esperamos la llegada para actualizar nuestro punto
		if i==1:
			await get_tree().create_timer(tiempo_espera_pedido).timeout
	nuevo_cliente.queue_free()
		# el cliente se fue, viene otro
	$Timer.wait_time = randf_range(3.0, 7.0)
	$Timer.start()
