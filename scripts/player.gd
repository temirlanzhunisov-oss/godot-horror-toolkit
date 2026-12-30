extends CharacterBody3D
## First-person controller. Uses physical WASD and captured mouse input.
@export var speed := 4.0
@export var sensitivity := 0.002
var camera: Camera3D
var flashlight: SpotLight3D
var prompt: Label
func _ready() -> void:
	camera = Camera3D.new()
	camera.position.y = 1.6
	add_child(camera)
	camera.current = true
	flashlight = SpotLight3D.new()
	flashlight.spot_range = 14.0
	flashlight.spot_angle = 35.0
	flashlight.light_energy = 3.0
	flashlight.shadow_enabled = true
	camera.add_child(flashlight)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * sensitivity)
		camera.rotation.x = clampf(camera.rotation.x - event.relative.y * sensitivity, -1.5, 1.5)
	if event is InputEventKey and event.pressed and not event.echo:
		match event.physical_keycode:
			KEY_ESCAPE: Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			KEY_F: flashlight.visible = not flashlight.visible
			KEY_E:
				var target = look_target()
				if is_instance_valid(target) and target.has_method("interact"):
					target.interact()
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func look_target() -> Object:
	var start := camera.global_position
	var query := PhysicsRayQueryParameters3D.create(start, start - camera.global_transform.basis.z * 3.0)
	query.exclude = [get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	return hit.get("collider")
func _physics_process(delta: float) -> void:
	var direction := Vector3.ZERO
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		direction.x = float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A))
		direction.z = float(Input.is_physical_key_pressed(KEY_S)) - float(Input.is_physical_key_pressed(KEY_W))
	direction = global_transform.basis * direction.normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if not is_on_floor(): velocity.y -= 9.8 * delta
	move_and_slide()
	if is_instance_valid(prompt):
		var target = look_target()
		prompt.text = "E — Interact" if is_instance_valid(target) and target.has_method("interact") else "+"
