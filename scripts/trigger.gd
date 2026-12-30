extends Area3D
## Emits once when a CharacterBody3D enters the area.
signal activated
@export var one_shot := true
var fired := false
func _ready() -> void:
	body_entered.connect(_entered)
func _entered(body: Node3D) -> void:
	if not body is CharacterBody3D or (one_shot and fired): return
	fired = true
	activated.emit()
