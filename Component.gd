extends Node2D

var BP
var Inv
var BPTileMap
var InvTileMap
var CurentTileMap
var shape = [Vector2i(0,0),Vector2i(1,0),Vector2i(1,1),Vector2i(1,2)]
var placed = false
var pickedUp = false
var currentMainCell

func _ready() -> void:
	BP = get_node("%Backpack")
	Inv = get_node("%Inventory")
	BPTileMap = BP.get_child(0)
	InvTileMap = Inv.get_child(0)
	
	place(0,0)

func _input(event) -> void:
	if event.is_action_pressed("LeftClick"): #press mouse button 1 (left mouse button)
		var mousePos = BPTileMap.getMousePos()
		print(mousePos)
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
				CurentTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,false)

func place(toX, toY):
	
	setTileMap(toX, toY)
	var canPlace = true
	
	for cell in shape:
		var targetCell = CurentTileMap.getCell(cell.x+toX,cell.y+toY)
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
			CurentTileMap.changeStatus(cell.x+toX,cell.y+toY,true)
		var targetCell = CurentTileMap.getCell(toX,toY)
		position.x = targetCell.posX
		position.y = targetCell.posY
		placed = true
	else:
		place(currentMainCell.x,currentMainCell.y)
		for cell in shape:
			CurentTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,true)
	
func setTileMap(toX, toY):
	for cell in shape:
		var BackpackCell = BPTileMap.getCell(cell.x+toX,cell.y+toY)
		var InvenoryCell = InvTileMap.getCell(cell.x+toX,cell.y+toY)
		if(BackpackCell != null):
			print("BP")
			CurentTileMap = BPTileMap
			break
		if(InvenoryCell != null):
			print("Inv")
			CurentTileMap = InvTileMap
			break
