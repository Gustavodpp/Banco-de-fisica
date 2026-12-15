extends CharacterBody2D

var velocidad := 250.0
var salto := -400.0
var gravedad := 1000.0
var empuje := 30.0

func _physics_process(delta: float) -> void:
	#gravedad
	if not is_on_floor():
		velocity.y += gravedad * delta

	#movimiento
	var dir := Input.get_axis("ui_left", "ui_right")
	velocity.x = dir * velocidad

	#salto
	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = salto

	move_and_slide()

	#cuando choca con una caja la empuuja
	for i in get_slide_collision_count():
		var cuerpo := get_slide_collision(i).get_collider()
		if cuerpo is RigidBody2D:
			cuerpo.apply_central_impulse(Vector2(dir * empuje, 0.0))
