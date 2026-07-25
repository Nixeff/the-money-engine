extends Popup

var componentTypes
var interact
var decidedComp
var madLabel

func _ready() -> void:
	interact = get_parent().get_parent().get_node("%Components")
	madLabel = get_node("MadLabel")
	componentTypes = ["Small", "Medium", "Large", "TheBigOne", "SlipstreamGen", "SmallBuff"]
	decidedComp = randi_range(0,componentTypes.size()-1)
	madLabel.text = "Do you want a " + (componentTypes[decidedComp]) + " component?"
	visible = true


func _on_timer_timeout() -> void:
	interact.createComponent(componentTypes[randi_range(0,componentTypes.size()-1)])
	queue_free()


func _on_button_pressed() -> void:
	interact.createComponent(componentTypes[decidedComp])
	queue_free()
