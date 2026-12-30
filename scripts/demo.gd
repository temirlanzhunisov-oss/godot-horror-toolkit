extends Node3D
const Player = preload("res://scripts/player.gd")
const Door = preload("res://scripts/door.gd")
const Flicker = preload("res://scripts/flicker.gd")
const Trigger = preload("res://scripts/trigger.gd")
var message: Label
func block(parent: Node3D, pos: Vector3, dimensions: Vector3, color: Color) -> void:
	var mesh := MeshInstance3D.new()
	var shape := BoxMesh.new()
	shape.size = dimensions
	mesh.mesh = shape
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mesh.material_override = mat
	mesh.position = pos
	parent.add_child(mesh)
	var collision := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = dimensions
	collision.shape = box
	collision.position = pos
	parent.add_child(collision)
func wall(pos: Vector3, dimensions: Vector3) -> void:
	var body := StaticBody3D.new()
	add_child(body)
	block(body, pos, dimensions, Color(0.24, 0.27, 0.29))
func _ready() -> void:
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color(0.02, 0.02, 0.03)
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.environment.ambient_light_color = Color(0.3, 0.35, 0.4)
	env.environment.ambient_light_energy = 0.25
	add_child(env)
	wall(Vector3(0,-0.25,0), Vector3(8,0.5,18))
	wall(Vector3(-4,1.5,0), Vector3(0.3,3,18))
	wall(Vector3(4,1.5,0), Vector3(0.3,3,18))
	wall(Vector3(0,1.5,9), Vector3(8,3,0.3))
	wall(Vector3(0,1.5,-9), Vector3(8,3,0.3))
	wall(Vector3(-2.5,1.5,0), Vector3(3,3,0.3))
	wall(Vector3(2.5,1.5,0), Vector3(3,3,0.3))
	var door := Door.new()
	door.position = Vector3(-1,0,0)
	add_child(door)
	block(door, Vector3(1,1.25,0), Vector3(1.95,2.5,0.18), Color(0.35,0.17,0.09))
	for z in [4.0,-4.0]:
		var lamp := Flicker.new()
		lamp.position = Vector3(0,2.7,z)
		lamp.omni_range = 8
		lamp.light_color = Color(1,0.65,0.4)
		add_child(lamp)
	var player := Player.new()
	player.position = Vector3(0,0.05,6)
	var collider := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.height = 1.7
	capsule.radius = 0.3
	collider.shape = capsule
	collider.position.y = 0.85
	player.add_child(collider)
	add_child(player)
	var ui := CanvasLayer.new()
	add_child(ui)
	var instructions := Label.new()
	instructions.text = "WASD: move | Mouse: look | E: door | F: light | Esc: release mouse"
	instructions.position = Vector2(16,16)
	ui.add_child(instructions)
	var cross := Label.new()
	ui.add_child(cross)
	cross.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	player.prompt = cross
	message = Label.new()
	message.position = Vector2(16,48)
	ui.add_child(message)
	var trigger := Trigger.new()
	trigger.position = Vector3(0,1,-4)
	var zone := CollisionShape3D.new()
	var volume := BoxShape3D.new()
	volume.size = Vector3(7,2,2)
	zone.shape = volume
	trigger.add_child(zone)
	trigger.activated.connect(func(): message.text = "Event triggered — demo complete.")
	add_child(trigger)
