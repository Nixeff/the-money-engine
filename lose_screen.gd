extends Node2D

var totalMoney = 0.0
var timeTaken = 0.0

func _ready() -> void:
	setStats()

func setStats():
	totalMoney = Stats.totalMoneyEarned
	timeTaken = Stats.timeElipsed
	get_node("Control/TotalMoney").text = "Total Money Earned: "+str(totalMoney)
	get_node("Control/TimeSurvived").text = "Time Survived: "+str(timeTaken)


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Main.tscn")
