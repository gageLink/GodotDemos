extends Node3D
var mi = false
signal mymesh
@export var part : String
@export var type : String
var sz

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if mi:
		$Label.visible = true
			
		#var surf = $Mesh.get_surface_override_material(0)
		#surf.emission_enabled = true
		scale = lerp(scale,Vector3.ONE*2 + Vector3.ONE*randf_range(-.1,.1),.1)
		
		
	else:
		$Label.visible = false
		#var surf = $Mesh.get_surface_override_material(0)
		#surf.emission_enabled = false
		scale = lerp(scale,Vector3.ONE,.1)

func setup(Type,Part):
	type = Type
	part = Part
	var att = attributes[type+part].duplicate(true)
	$Mesh.mesh = load(att[2])
	$Mesh.rotation = att[3]
	$Mesh.position = att[4]
	var cs = CollisionShape3D.new()
	var css = BoxShape3D.new()
	css.size = att[5]
	sz = css.size
	cs.shape = css
	cs.position = att[6]
	$MouseInnerator.add_child(cs)
	$Label/Label.text = att[7]
	
	pass

func _on_mouse_innerator_mouse_entered() -> void:
	mi = true


func _on_mouse_innerator_mouse_exited() -> void:
	mi = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("leftclick") and mi:
		emit_signal("mymesh", $Mesh.mesh, part,type)
		
var attributes = {
	"BasicMag" = ["Mag","Basic","res://Art/Mags/MagMesh.obj",Vector3.ZERO,Vector3(8.,0.,13.),Vector3(26.,1.,35.),Vector3(-2.,24.,-3.),"Basic Mag\nCame in the box\n\nImbues bullets with all the\npower of a speeding bullet",Color(1.,1.,1.,1.)],
	"IceMag" = ["Mag","Ice","res://Art/Mags/MagMesh.obj",Vector3.ZERO,Vector3(8.,0.,13.),Vector3(26.,1.,35.),Vector3(-2.,24.,-3.),"Ice Mag\nReturn to the briny deep\nwhen done\nImbues bullets with all the\npower of a ice cube",Color(0.,.6,1.,1.)],
	"FireMag" = ["Mag","Ice","res://Art/Mags/MagMesh.obj",Vector3.ZERO,Vector3(8.,0.,13.),Vector3(26.,1.,35.),Vector3(-2.,24.,-3.),"Fire Mag\nMy cousin found this one\nin his ear\nImbues bullets with all the\npower of a regular campfire",Color(1.,.3,.3,1.)],
	"BasicSight" = ["Sight","Basic","res://Art/Sights/IronSightsMesh.obj",Vector3(0.,0.,PI / 6),Vector3(0.,0.,-8.),Vector3(15.,1.,26.),Vector3(0,24,4),"Stock Sight\nClassic Iron Sight\nCame in the box\nBalances Power, Turn Order",Color(1.,1.,1.,1.)],
	"ScopeSight" = ["Sight","Scope","res://Art/Sights/ScopeSightMesh.obj",Vector3(0.,0.,PI / 6),Vector3(0.,0.,-8.),Vector3(15.,1.,18.),Vector3(0,24,0),"Scope Sight\nThe Lensed Wonder\nYou'll shoot their eyes out\n\nTrades Power for Turn Order",Color(1.,1.,1.,1.)],
	"BasicBarrel" = ["Barrel","Basic","res://Art/Barrels/BasicBarrelMesh.obj", Vector3(0.,0.,PI / 6),Vector3(-20.,0.,0.),Vector3(47.,1.,7.),Vector3(1,24,0),"Basic Barrel\nCame in the box\nShoot straight\naim true\nBalances Power and Aggro",Color(1.,1.,1.,1.)],
	"BlowbackBarrel" = ["Barrel","Blowback","res://Art/Barrels/BlowbackBarrelMesh.obj", Vector3(0.,0.,PI / 6),Vector3(-20.,0.,0.),Vector3(32.,1.,19.),Vector3(-6,24,6),"Blowback Barrel\nGuarun-fucking-teed your \nMIL dares you to fire\n\nTrades Aggro Drawn, Power",Color(1.,1.,1.,1.)],
	"BonkersBarrel" = ["Barrel","Bonkers","res://Art/Barrels/BonkersBarrelMesh.obj", Vector3(0.,0.,PI / 6),Vector3(-26.,0.,0.),Vector3(50.,1.,20.),Vector3(-2,24,0),"Bonkers Barrel\nCould fire any which way!\nWill def be forward tho\n\nDecreases Aggro, Power",Color(1.,1.,1.,1.)],
	"StockStock" = ["Stock","Stock","res://Art/Stocks/StockStockMesh.obj", Vector3(0.,0.,PI / -6),Vector3(11.,0.,8.),Vector3(50.,1.,20.),Vector3(-2,24,0),"Stock Stock\nStock that came in the box\n\nBalances Knockback, Power",Color(1.,1.,1.,1.)],
	"SpringStock" = ["Stock","Spring","res://Art/Stocks/SpringStockMesh.obj", Vector3(0.,0.,PI / -6),Vector3(11.,0.,8.),Vector3(50.,1.,20.),Vector3(-2,24,0),"Spring Stock\nI ripped these bad boys off a\nToyota Yaris\n\nDecreases Knockback, Power",Color(1.,1.,1.,1.)]
}
