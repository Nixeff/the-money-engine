extends "res://Component_Base/Component.gd"
var player

func setUpShape():
	shape = [Vector2i(0,0)]

func _enter_tree() -> void:
	super()
	player = get_parent().get_parent().get_node("%Player")
	

func _process(delta: float) -> void:
	super(delta)
	Hitbox = get_node("CollisionShape2D")

func effect():
	super()
	player.addMoney(1)
