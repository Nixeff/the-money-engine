extends Node

var BP
var BPTileMap
var shape = [Vector2i(0,0),Vector2i(1,0),Vector2i(1,1),Vector2i(1,2)]
var placed = false
var currentMainCell

func _ready() -> void:
	BP = get_node("%Backpack")
	BPTileMap = BP.get_child(0)
	
	place(0,0)

func _process(delta: float) -> void:
	
	if Input.is_mouse_button_pressed(1): #press mouse button 1 (left mouse button)
		place(0,0)

func place(toX, toY):
	var mousePos = BPTileMap.getMousePos()
	var canPlace = true
	
	for cell in shape:
		var targetCell = BPTileMap.getCell(cell.x+mousePos.x,cell.y+mousePos.y)
		if(targetCell == null):
			canPlace = false
			break
		if(targetCell.isFull):
			print("Bad")
			canPlace = false
			break
		else:
			print("Good")
	
	if canPlace:
		if placed:
			for cell in shape:
				BPTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,false)
		currentMainCell = Vector2i(mousePos.x,mousePos.y)
		for cell in shape:
			BPTileMap.changeStatus(cell.x+mousePos.x,cell.y+mousePos.y,true)
	
