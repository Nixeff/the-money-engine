extends "res://Component_Base/Component.gd"
var player

func _enter_tree() -> void:
	super()
	player = get_parent().get_parent().get_node("%Player")

func setUpShape():
	shape = [Vector2i(0,0),Vector2i(1,0),Vector2i(1,1),Vector2i(0,1)]

func _process(delta: float) -> void:
	super(delta)
	Hitbox = get_node("CollisionShape2D")

func check(sender = {}):
	return {"MoneyGainModifier":0}
	
func effect(modifier):
	print("hi")
	if(Active):
		player.addMoney(0.5)
	
