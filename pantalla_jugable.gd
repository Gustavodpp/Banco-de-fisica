extends Node2D

@onready var caja: RigidBody2D = $Caja
@onready var pendulo: RigidBody2D = $Pendulo
@onready var articulacion: PinJoint2D = $Articulacion
@onready var brazo: Line2D = $Brazo
@onready var mensaje: Label = $Interfaz/Mensaje

var ganado := false

func _process(_delta: float) -> void:
	#brazo del pendulo
	brazo.points = PackedVector2Array([articulacion.position, pendulo.position])

func _on_meta_body_entered(cuerpo: Node2D) -> void:
	if cuerpo == caja and not ganado:
		ganado = true
		mensaje.text = "ganaste!!!"

func _on_golpe_body_entered(cuerpo: Node2D) -> void:
	#si el pendulo toca al jugador se muere
	if cuerpo.is_in_group("jugador"):
		get_tree().reload_current_scene.call_deferred()
