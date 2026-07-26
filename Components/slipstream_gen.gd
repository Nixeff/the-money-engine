extends "res://Component_Base/Component.gd"
var player
var gear
var gearSpeed = 0
var gearMaxSpeed = 50

func _enter_tree() -> void:
	super()
	player = get_parent().get_parent().get_node("%Player")

func setUpShape():
	gear = get_node("Node2D")
	shape = [Vector2i(0,0)]

func _process(delta: float) -> void:
	super(delta)
	if(gearSpeed > 0):
		var rotation = gearSpeed*delta
		gear.rotate(rotation)
		gearSpeed -= 0.05
	
	Hitbox = get_node("CollisionShape2D")

func check(sender = {}):
	print("hi")
	effect(0)
	return {"MoneyGainModifier":0}
	
func effect(modifier):
	amount = 1
	if gearSpeed < gearMaxSpeed && Active:
		gearSpeed += 2	
	player.addMoney(1)
	showProduceNotification()
