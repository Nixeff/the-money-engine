extends "res://Component_Base/Component.gd"
var player

@export var MedMoneyGen: PackedScene

func _enter_tree() -> void:
	super()
	player = get_parent().get_parent().get_node("%Player")

func setUpShape():
	shape = [Vector2i(0,0),Vector2i(0,1)]

func _process(delta: float) -> void:
	super(delta)
	Hitbox = get_node("CollisionShape2D")

func effect(modifier):
	super(modifier)
	player.addMoney(5+modifier.MoneyGainModifier)
