extends Node

var money
var mainPayment = 1
var timeElipsed = 0.0
var totalMoneyEarned = 0.0
@onready var CompTimer = get_parent().get_node("ComponentTimer")
@onready var Timeline = get_parent().get_node("Timeline")

func _ready():
	money = get_meta("Money")

func addMoney(number):
	money+=number

func lose():
	CompTimer.stop()
	Timeline.queue_free()
	print("You lost")
	print(totalMoneyEarned)
	print(timeElipsed)

func takeMoney(number):
	money-=number
	if money < 0:
		lose()

func payMoney(number):
	if(money-number >0):
		money-=number
		return true
	else:
		return false

func getMoney():
	return money

func _process(delta: float) -> void:
	get_node("%Money").changeText(money)

func addToTotalMoneyEarned(amount):
	totalMoneyEarned += amount

func _on_time_elipsed_timeout() -> void:
	timeElipsed += 0.05
