extends Node2D

var totalMoney = 0.0
var timeTaken = 0.0
var longestSurvival = 0.0
var mostMoneyEarned = 0.0

func _ready() -> void:
	setStats()

func setStats():
	totalMoney = Stats.totalMoneyEarned
	timeTaken = Stats.timeElipsed
	if(totalMoney > Stats.mostMoneyEarned):
		Stats.mostMoneyEarned = totalMoney
	if(timeTaken > Stats.longestSurvival):
		Stats.longestSurvival = timeTaken
	mostMoneyEarned = Stats.mostMoneyEarned
	longestSurvival = Stats.longestSurvival
	get_node("Control/TotalMoney").text = "Total Money Earned: "+str(totalMoney)
	get_node("Control/TimeSurvived").text = "Time Survived: "+str(floor(timeTaken))
	get_node("Control/TotalMoney2").text = "All Time Best Total Money Earned: "+str(mostMoneyEarned)
	get_node("Control/TimeSurvived2").text = "All Time Best Time Survived: "+str(floor(longestSurvival))


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Main.tscn")
