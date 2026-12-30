extends AnimatableBody3D
## Hinged door. Place the mesh and collision off-center from the hinge.
@export var open_angle := 90.0
@export var duration := 0.65
var opened := false
var motion: Tween
var closed_y: float
func _ready() -> void:
	closed_y = rotation.y
func interact() -> void:
	opened = not opened
	if motion and motion.is_running(): motion.kill()
	motion = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	motion.tween_property(self, "rotation:y", closed_y + deg_to_rad(open_angle if opened else 0.0), duration)
