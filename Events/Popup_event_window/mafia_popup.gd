extends Popup

var time
var TimeLabel
var components
var EventBord
var ComponentTimer

func _ready() -> void:
	components = get_parent().get_parent().get_node("%Components").get_children()
	EventBord = get_parent().get_parent().get_node("%EventBord").get_child(0)
	ComponentTimer = get_parent().get_parent().get_node("ComponentTimer") 
	TimeLabel = get_node("TimeLabel")
	EventBord.visible = true
	for comp in components:
		comp.changeActiveEvent(self)
	time = 5
	ComponentTimer.stop()

func Activate(chosenComp):
	ComponentTimer.start()
	chosenComp.delete()
	for comp in components:
		comp.changeActiveEvent(self)
	EventBord.visible = false
	queue_free()


func _on_timer_timeout() -> void:
	time -= 1
	TimeLabel.text = str(time)
	if time <= 0:
		ComponentTimer.start()
		components = get_parent().get_parent().get_node("%Components").get_children()
		for comp in components:
			comp.changeActiveEvent(self)
		EventBord.visible = false
		queue_free()

func _on_visibility_changed() -> void:
	visible = true
