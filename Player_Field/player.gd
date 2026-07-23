extends Node

var money

func _ready():
	money = get_meta("Money")

func addMoney(number):
	money+=number

func takeMoney(number):
	money-=number

func getMoney():
	return money

func _process(delta: float) -> void:
	get_node("%Money").changeText(money)
