extends CharacterBody3D
#mps
@export var speed = 14

@export var fall_accelleration = 75

@export var jump_impulse = 20

@export var bounce_impulse = 16

var target_velocity = Vector3.ZERO

signal hit

func _physics_process(delta: float) -> void:
	#local variable to store input direction
	var direction = Vector3.ZERO
	
	#check for move input and update direction 
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	
	#z axes are swapped because newton fucking hates me or something. bastard asshole.
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
	if Input.is_action_pressed("move_back"):
		direction.z += 1
	
	
	
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		#setting the basis property will affect the rotation of the node
		$pivot.basis = Basis.looking_at(direction)
		 

	target_velocity = direction * speed

	#ye ol gravitee
	if not is_on_floor():
		target_velocity.y -= fall_accelleration*delta
		
	#the ol up and down if it was just the up part
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		target_velocity.y += jump_impulse
	#take a gander at all collissions this frame
	for index in range(get_slide_collision_count()):
		#look through them there collissions
		var collision = get_slide_collision(index)
		
		#the mob will get removed on the first collision
		#if a second or more are detected, they will return null once the mob gets deleted
		if collision.get_collider() == null:
			continue
		
		#if collision is with a mob
		if collision.get_collider().is_in_group("mob"):
			var mob = collision.get_collider()
			#check that the hit is coming from above the mob
			if Vector3.UP.dot(collision.get_normal()) > 0.1:
				mob.squash()
				target_velocity.y = bounce_impulse
				break
	
	#and finally actually fucking move
	velocity = target_velocity
	move_and_slide()


func _on_mob_detector_body_entered(_body: Node3D) -> void:
	die()

func die():
	hit.emit()
	queue_free()
