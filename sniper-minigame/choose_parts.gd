extends Node3D
var swing = 0; var sw2 = 0
var Partner: PackedScene = preload("res://part.tscn")
signal apply
var parts = [["Mag","Basic","Ice","Fire"],["Sight","Basic","Scope"],["Barrel","Basic","Blowback","Bonkers"],["Stock","Stock","Spring"]]
var partshere = []

func _init() -> void:
	for types in parts:
		var tsf = 0 #types so far
		var part = types.pop_front()
		for type in types:
			var np = Partner.instantiate()
			np.name = type+part
			add_child(np)
			np.mymesh.connect(_on_mymesh)
			np.setup(type,part)
			placepiece(np, part, tsf)
			tsf += 1
			partshere.append(np)

func _process(delta: float) -> void:
	if $LightPivot.rotation.z > PI/2.0:
		swing = 1.0
	if $LightPivot.rotation.z < -PI / 2.0:
		swing = 0.0
	if $SecLightPivot.rotation.x > PI/2.0:
		sw2 = 1.0
	if $SecLightPivot.rotation.x < -PI / 2.0:
		sw2 = 0.0
	$LightPivot.rotation.z += (delta + -2*delta*swing)
	$SecLightPivot.rotation.x += .7*(delta + -2*delta*sw2)
	#$SecLightPivot.rotation.z += .1*(delta + -2*delta*sw2)

func placepiece(part, type, tsf):
	match type:
		"Mag":
			#all mags are same size, 26, no checking needed
			part.position.z = -50
			part.position.x = tsf*26
			#for all prev pieces of this type, move em leftover
			if tsf > 0:
				var l = -1*tsf
				for i in tsf:
					partshere[l].position.x -= 26
					l += 1
		"Sight":
			part.position.z = 50
			if tsf == 0:
				part.position.x = 60
			else:
				part.position.x = partshere[-1].position.x - partshere[-1].sz.x - part.sz.x
		"Barrel":
			part.position.x = 100
			if tsf == 0:
				part.position.z = 30
			else:
				part.position.z = partshere[-1].position.z - partshere[-1].sz.z/tsf - part.sz.z/tsf
		"Stock":
			part.position.x = -100
			if tsf == 0:
				part.position.z = 40
			else:
				part.position.z = partshere[-1].position.z - partshere[-1].sz.z/tsf - part.sz.z/tsf
				
	pass

func _on_mymesh(mesh,part,type):
	apply.emit(mesh,part,type)
