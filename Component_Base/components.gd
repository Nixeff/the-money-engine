extends Node



var components = get_children() 
var timer
var preComponents = {"TheBigOne":preload("res://Components/TheBigOne.tscn"),"SlipstreamGen":preload("res://Components/SlipstreamGen.tscn"),"Small": preload("res://Components/SmallMoneyGen.tscn"), "Medium": preload("res://Components/MedMoneyGen.tscn"), "Large": preload("res://Components/SquareGen.tscn"),"SmallBuff": preload("res://Components/SmallBuffComp.tscn")}

func addTime(amount):
	components = get_children() 
	for child in components:
		child.addTimer(1)

func checkForTheBigOne():
	for child in components:
		if child.get_meta("Title","na") == "TheBigOne":
			child.effect(0)

func _on_component_timer_timeout() -> void:
	addTime(0.05)
	
func _ready() -> void:
	createComponent("SlipstreamGen")


func _on_component_timer_ready() -> void:
	timer = get_node("%ComponentTimer")
	timer.start()

func createComponent(CID):
	var newComp = preComponents[CID].instantiate()
	add_child(newComp)
