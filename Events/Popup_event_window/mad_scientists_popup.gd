extends Popup

var componentTypes
var interact
var decidedComp
var TextLabel
var TimeLabel
var time

func _ready() -> void:
	time = 5
	
	interact = get_parent().get_parent().get_node("%Components")
	TextLabel = get_node("TextLabel")
	TimeLabel = get_node("TimeLabel")
	componentTypes = ["Small", "Medium", "Large", "TheBigOne", "SlipstreamGen", "SmallBuff"]
	decidedComp = randi_range(0,componentTypes.size()-1)
	TextLabel.text = "Take this crazy " + (componentTypes[decidedComp]) + " component!\nor wait and get a boring random component."
	TimeLabel.text = str(time)
	visible = true

func _on_timer_timeout() -> void:
	time -= 1
	TimeLabel.text = str(time)
	if time <= 0:
		interact.createComponent(componentTypes[randi_range(0,componentTypes.size()-1)])
		queue_free()

func _on_button_pressed() -> void:
	interact.createComponent(componentTypes[decidedComp])
	queue_free()

func _on_visibility_changed() -> void:
	visible = true
