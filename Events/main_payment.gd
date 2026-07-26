extends "res://Events/event_base.gd"

var payment = 10

func _ready() -> void:
	time = 20
	remainingTime = time
	speed = distance/10
	interact = get_parent().get_parent().get_node("%Player")
	payment = ceil(payment*interact.mainPayment)
	get_node("AmountToPay").text = str(payment)

func effect():
	super()
	interact.takeMoney(payment)
	interact.mainPayment = interact.mainPayment*1.75
