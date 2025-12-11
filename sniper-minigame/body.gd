extends Node3D
var x
var y
var selfset = true
var types = ["","","",""]

var ct = 0
var sett:=[0,0,0,0]

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		ct +=1
		match ct:
			1:
				sett[0] = 1
				pass
			2:
				sett[1]  = 1
				pass
			3:
				sett[2] = 1
				pass
			4:
				sett[3] = 1
				pass
			5:
				sett = [0,0,0,0]
				ct = 0 
				pass

func _process(delta: float) -> void:
	if selfset:
		x = $Area2D.get_global_mouse_position().x
		y = $Area2D.get_global_mouse_position().y
	var p = Vector2(x,y)
	x = clamp(x,0.0,1152.0)
	y = clamp(y,0.0,648.0)
	if p == Vector2(x,y):
		x /= 1152
		y /= 648
		x-=0.5
		y-=0.5
		$MeshPivot.rotation.x = lerp($MeshPivot.rotation.x,y * PI / 4,.1)
		$MeshPivot.rotation.z = lerp($MeshPivot.rotation.z,-1 * x * PI / 4,.1)
		$Area2D/Label.modulate = Color(1.0,0.0,0.0)
		pass
	else:
		$Area2D/Label.modulate = Color(1,1,1)
		
		$MeshPivot.rotation = lerp($MeshPivot.rotation,Vector3.ZERO,.1)
	$Area2D/Label.text = var_to_str(x) + ',' + var_to_str(y)
	if sett[0]==1:
		$MeshPivot/BarrelPivot/BarrelMesh.position.x = lerp($MeshPivot/BarrelPivot/BarrelMesh.position.x,0.0,.05)
		if $MeshPivot/BarrelPivot/BarrelMesh.position.x > 0.1:
			$MeshPivot/BarrelPivot/BarrelMesh.rotation.x +=2*delta
			if $MeshPivot/BarrelPivot/BarrelMesh.rotation.x > 2*PI: $MeshPivot/BarrelPivot/BarrelMesh.rotation.x -= 2*PI
		else:
			$MeshPivot/BarrelPivot/BarrelMesh.rotation.x = lerp($MeshPivot/BarrelPivot/BarrelMesh.rotation.x,2*PI,0.05)
	else:
		$MeshPivot/BarrelPivot/BarrelMesh.position.x = 200
		
	if sett[1]==1:
		$MeshPivot/StockPivot/StockMesh.position.x = lerp($MeshPivot/StockPivot/StockMesh.position.x,0.0,0.05)
	else:
		$MeshPivot/StockPivot/StockMesh.position.x = -200
		
	if sett[2]==1:
		if $MeshPivot/MagPivot/MagMesh.position.z > -15:
			$MeshPivot/MagPivot/MagMesh.rotation.y = lerp($MeshPivot/MagPivot/MagMesh.rotation.y,0.0,0.08)
			if $MeshPivot/MagPivot/MagMesh.rotation.y < .01:
				$MeshPivot/MagPivot/MagMesh.position.z = lerp($MeshPivot/MagPivot/MagMesh.position.z,0.0,0.2)
		else:
			$MeshPivot/MagPivot/MagMesh.position.z = lerp($MeshPivot/MagPivot/MagMesh.position.z,0.0,0.05)
	else:
		$MeshPivot/MagPivot/MagMesh.position.z = -200
		$MeshPivot/MagPivot/MagMesh.rotation.y = PI / 8
		
			
	if sett[3]==1:
		$MeshPivot/SightPivot/SightMesh.position.z = lerp($MeshPivot/SightPivot/SightMesh.position.z,0.0,0.05)
		if $MeshPivot/SightPivot/SightMesh.position.z < 0.5:
			$MeshPivot/SightPivot/SightMesh.position.x = lerp($MeshPivot/SightPivot/SightMesh.position.x,0.0,0.05)
			$MeshPivot/SightPivot/SightMesh.position.z = lerp($MeshPivot/SightPivot/SightMesh.position.z,0.0,0.05)
	else:
		$MeshPivot/SightPivot/SightMesh.position.x = 27
		$MeshPivot/SightPivot/SightMesh.position.z = 80
		
	if sett == [0,0,0,0]:
		$MeshPivot/BarrelPivot/BarrelMesh.position.x = 200
		$MeshPivot/StockPivot/StockMesh.position.x = -200
		$MeshPivot/MagPivot/MagMesh.position.z = -200
		$MeshPivot/MagPivot/MagMesh.rotation.y = PI / 8
		$MeshPivot/SightPivot/SightMesh.position.x = 27
		$MeshPivot/SightPivot/SightMesh.position.z = 80
		
	match sett:
		"barrel":
			$MeshPivot/BarrelPivot/BarrelMesh.position.x = lerp($MeshPivot/BarrelPivot/BarrelMesh.position.x,0.0,.05)
			if $MeshPivot/BarrelPivot/BarrelMesh.position.x > 0.1:
				$MeshPivot/BarrelPivot/BarrelMesh.rotation.x +=2*delta
				if $MeshPivot/BarrelPivot/BarrelMesh.rotation.x > 2*PI: $MeshPivot/BarrelPivot/BarrelMesh.rotation.x -= 2*PI
			else:
				$MeshPivot/BarrelPivot/BarrelMesh.rotation.x = lerp($MeshPivot/BarrelPivot/BarrelMesh.rotation.x,2*PI,0.05)
		"stock":
			$MeshPivot/StockPivot/StockMesh.position.x = lerp($MeshPivot/StockPivot/StockMesh.position.x,0.0,0.05)
		"mag":
			$MeshPivot/MagPivot/MagMesh.position.z = lerp($MeshPivot/MagPivot/MagMesh.position.z,0.0,0.05)
			pass
		"sight":
			$MeshPivot/SightPivot/SightMesh.position.x = lerp($MeshPivot/SightPivot/SightMesh.position.x,0.0,0.05)
			pass
		"reset":
			$MeshPivot/BarrelPivot/BarrelMesh.position.x = 200
			$MeshPivot/StockPivot/StockMesh.position.x = -200
			$MeshPivot/MagPivot/MagMesh.position.z = -200
			$MeshPivot/SightPivot/SightMesh.position.x = 200
			pass


func _on_choose_parts_apply(mesh, part, type) -> void:
	match part:
		"Barrel":
			if sett[0] == 0: #set it and forget it
				$MeshPivot/BarrelPivot/BarrelMesh.mesh = mesh
				sett[0] = 1
			else: #reset it and forget it
				if types[0] == type:
					sett[0] = 0
				else:
					sett[0]=0
					await get_tree().create_timer(.1).timeout
					$MeshPivot/BarrelPivot/BarrelMesh.mesh = mesh
					sett[0] = 1
			types[0] = type
			pass
		"Mag":
			if sett[2] == 0: #set it and forget it
				$MeshPivot/MagPivot/MagMesh.mesh = mesh
				sett[2] = 1
			else: #reset it and forget it
				if types[2] == type:
					sett[2] = 0
				else:
					sett[2]=0
					await get_tree().create_timer(.1).timeout
					$MeshPivot/MagPivot/MagMesh.mesh = mesh
					sett[2] = 1
			types[2] = type
		"Sight":
			if sett[3] == 0: #set it and forget it
				$MeshPivot/SightPivot/SightMesh.mesh = mesh
				sett[3] = 1
			else: #reset it and forget it
				if types[3] == type:
					sett[3] = 0
				else:
					sett[3]=0
					await get_tree().create_timer(.1).timeout
					$MeshPivot/SightPivot/SightMesh.mesh = mesh
					sett[3] = 1
			types[3] = type
		"Stock":
			if sett[1] == 0: #set it and forget it
				$MeshPivot/StockPivot/StockMesh.mesh = mesh
				sett[1] = 1
			else: #reset it and forget it
				if types[1] == type:
					sett[1] = 0
				else:
					sett[1]=0
					await get_tree().create_timer(.1).timeout
					$MeshPivot/StockPivot/StockMesh.mesh = mesh
					sett[1] = 1
			types[1] = type
			pass
