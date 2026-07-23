extends "res://Component_Base/Component.gd"
var player

func _ready() -> void:
	super()
	player = get_node("%Player")
	shape = [Vector2i(0,0)]

func _process(delta: float) -> void:
	super(delta)
	Hitbox = get_node("CollisionShape2D")

func effect():
	super()
	player.addMoney(1)
