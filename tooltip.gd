extends Control
@onready var Name = get_node("%Name")
@onready var Description = get_node("%Description")

func setUp(title, desc):
	Name.text = title
	Description.text = desc

func toggleVisibility():
	if visible:
		visible = false
	else:
		visible = true

func toolTipToMouse():
	position = Vector2(get_global_mouse_position().x+10,get_global_mouse_position().y+10)

func _process(delta: float) -> void:
	toolTipToMouse()
