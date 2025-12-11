extends CharacterBody3D

@export var min_speed = 10
@export var max_speed = 18
signal squashed

func _physics_process(_delta: float) -> void:
	move_and_slide()

func initialize(start_position, player_position):
	#look for char and go to them fuckin GET EM
	look_at_from_position(start_position,player_position,Vector3.UP)
	#but dont get em too hard now, y'hear?
	rotate_y(randf_range(-PI/6,PI/6))
	
	#speed it up
	var random_speed = randi_range(min_speed,max_speed)
	#calculate a forward velocity
	velocity = Vector3.FORWARD * random_speed
	
	velocity = velocity.rotated(Vector3.UP,rotation.y)

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
	pass # Replace with function body.

func squash():
	squashed.emit()
	queue_free()
