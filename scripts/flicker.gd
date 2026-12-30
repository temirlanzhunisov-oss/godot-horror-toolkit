extends OmniLight3D
@export var base_energy := 1.5
@export var interval := 0.12
var elapsed := 0.0
func _process(delta: float) -> void:
	elapsed += delta
	if elapsed >= maxf(interval, 0.01):
		elapsed = 0.0
		light_energy = base_energy * (0.15 if randf() < 0.16 else randf_range(0.8, 1.1))
