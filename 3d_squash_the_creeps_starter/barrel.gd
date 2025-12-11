extends CharacterBody3D
var dir = 0
func _process(delta: float) -> void:
	var z = $LightPivot.rotation.z
	if $LightPivot.rotation.z > PI / 2:
		dir = 1
	if $LightPivot.rotation.z < -1 * PI/4:
		dir = 0
	$LightPivot.rotate_z(delta + -2 * dir * delta)
