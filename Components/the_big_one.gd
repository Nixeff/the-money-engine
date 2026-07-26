extends "res://Component_Base/Component.gd"
var player
var gear
var gearSpeed = 0
var gearMaxSpeed = 50

func _enter_tree() -> void:
	super()
	player = get_parent().get_parent().get_node("%Player")

func _ready() -> void:
	gear = get_node("Node2D")

func setUpShape():
	shape = [Vector2i(0,0),Vector2i(1,0),Vector2i(1,1),Vector2i(0,1)]

func _process(delta: float) -> void:
	super(delta)
	if(gearSpeed > 0):
		var rotation = gearSpeed*delta
		gear.rotate(rotation)
		gearSpeed -= 0.05
	
	Hitbox = get_node("CollisionShape2D")

func check(sender = {}):
	return {"MoneyGainModifier":0}
	
func effect(modifier):
	amount = 0.5
	if gearSpeed < gearMaxSpeed && Active:
		gearSpeed += 1	
	if(Active):
		player.addMoney(0.5)
	showProduceNotification()
