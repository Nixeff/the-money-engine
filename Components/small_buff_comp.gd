extends "res://Component_Base/Component.gd"
var player

func _enter_tree() -> void:
	super()
	player = get_parent().get_parent().get_node("%Player")

func setUpShape():
	shape = [Vector2i(0,0)]

func _process(delta: float) -> void:
	super(delta)
	Hitbox = get_node("CollisionShape2D")

func check(sender = {}):
	print("hi")
	if(sender.Cooldown>0):
		return({"MoneyGainModifier":1})
	else:
		return {"MoneyGainModifier":0}
	
