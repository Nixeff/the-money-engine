extends "res://Events/event_base.gd"

var payment = 10

func _ready() -> void:
	time = 20
	speed = distance/time
	interact = get_parent().get_parent().get_node("%Player")
	payment = payment*interact.mainPayment
	get_node("AmountToPay").text = str(payment)

func effect():
	super()
	interact.takeMoney(floor(payment))
	interact.mainPayment = interact.mainPayment*2

func _on_timer_timeout() -> void:
	time -= 1
	updateTimeText()
	distance -= speed
