extends "res://Component_Base/Component.gd"
var player
var background
var fireAnimation = [[Vector2i(3,2),Vector2i(4,2)],[Vector2i(3,3),Vector2i(4,3)],[Vector2i(3,4),Vector2i(4,4)],[Vector2i(3,5),Vector2i(4,5)]]
var random = RandomNumberGenerator.new()
var nextFrame = floor(random.randf_range(0,3))
var fireCooldown = random.randf_range(8,12)
var fireRemainingCooldown = 0

func setUpShape():
	shape = [Vector2i(0,0),Vector2i(0,1),Vector2i(1,1),Vector2i(1,0)]

func _ready() -> void:
	background = get_node("Background")

func _enter_tree() -> void:
	super()
	player = get_parent().get_parent().get_node("%Player")

func addTimer(time):
	super(time)
	fireRemainingCooldown += time
	if(fireRemainingCooldown>fireCooldown):
		if(nextFrame == 3):
			nextFrame = 0
		else:
			nextFrame+=1
		background.set_cell(Vector2i(0,1), 0, fireAnimation[nextFrame][0],0)
		background.set_cell(Vector2i(1,1), 0, fireAnimation[nextFrame][1],0)
		fireRemainingCooldown = 0
	

func _process(delta: float) -> void:
	super(delta)
	Hitbox = get_node("CollisionShape2D")

func effect(modifier):
	super(modifier)
	amount = 20+modifier.MoneyGainModifier
	player.addMoney(amount)
	showProduceNotification()
