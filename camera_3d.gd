extends Camera3D

var mouse_sensitivity = 0.002
var speed = 5.0

var rotation_x = 0.0
var rotation_y = 0.0
var target_rotation_x = 0.0
var target_rotation_y = 0.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion:
		target_rotation_y -= event.relative.x * mouse_sensitivity
		target_rotation_x -= event.relative.y * mouse_sensitivity
		target_rotation_x = clamp(target_rotation_x, -1.5, 1.5)

func _process(delta):
	# Smooth rotation interpolation
	rotation_x = lerp(rotation_x, target_rotation_x, 0.5)
	rotation_y = lerp(rotation_y, target_rotation_y, 0.5)
	
	rotation = Vector3(rotation_x, rotation_y, 0.0)
	
	# Movement (same as before)
	var direction = Vector3.ZERO
	var basis = global_transform.basis
	
	if Input.is_action_pressed("move_forward"):
		direction -= basis.z
	if Input.is_action_pressed("move_backward"):
		direction += basis.z
	if Input.is_action_pressed("move_left"):
		direction -= basis.x
	if Input.is_action_pressed("move_right"):
		direction += basis.x
		
	direction.y = 0
	direction = direction.normalized()
		
	if direction != Vector3.ZERO:
		position += direction * speed * delta
