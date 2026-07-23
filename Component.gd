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

func _input(event) -> void:
	
	if event.is_action_pressed("LeftClick"): #press mouse button 1 (left mouse button)
		var mousePos = BPTileMap.getMousePos()
		place(mousePos.x,mousePos.y)

func place(toX, toY):
	
	var canPlace = true
	
	for cell in shape:
		var targetCell = BPTileMap.getCell(cell.x+toX,cell.y+toY)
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
		currentMainCell = Vector2i(toX,toY)
		for cell in shape:
			BPTileMap.changeStatus(cell.x+toX,cell.y+toY,true)
		placed = true
	
