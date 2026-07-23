extends Node2D

var BP
var BPTileMap
var shape = [Vector2i(0,0),Vector2i(1,0),Vector2i(1,1),Vector2i(1,2)]
var placed = false
var pickedUp = false
var currentMainCell

func _ready() -> void:
	BP = get_node("%Backpack")
	BPTileMap = BP.get_child(0)
	
	place(0,0)

func _input(event) -> void:
	if event.is_action_pressed("LeftClick"): #press mouse button 1 (left mouse button)
		var mousePos = BPTileMap.getMousePos()
		if(pickedUp):
			print(mousePos)
			place(mousePos.x/8,mousePos.y/8)
		pickUp()

func _process(delta: float) -> void:
	if pickedUp:
		position.x = get_global_mouse_position().x
		position.y = get_global_mouse_position().y

func pickUp():
	if pickedUp:
		pickedUp = false
	else:
		pickedUp = true
		if placed:
			for cell in shape:
				BPTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,false)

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
		currentMainCell = Vector2i(toX,toY)
		for cell in shape:
			BPTileMap.changeStatus(cell.x+toX,cell.y+toY,true)
		var targetCell = BPTileMap.getCell(toX,toY)
		position.x = targetCell.posX
		position.y = targetCell.posY
		placed = true
	else:
		place(currentMainCell.x,currentMainCell.y)
		for cell in shape:
			BPTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,true)
	
