extends StaticBody2D

var Hovered = false
var Cooldown
var RemainingCooldown
var BP
var Inv
var BPTileMap
var InvTileMap
var CurentTileMap
var Hitbox
var shape = [Vector2i(0,0)]
var placed = false
var pickedUp = false
var currentMainCell

func _ready() -> void:
	BP = get_node("%Backpack")
	Inv = get_node("%Inventory")
	BPTileMap = BP.get_child(0)
	InvTileMap = Inv.get_child(0)
	CurentTileMap = BPTileMap
	Cooldown = get_meta("Cooldown")
	RemainingCooldown = Cooldown
	
	if(Hitbox == null):
		print("Hitbox is undefined")
	
	place(0,0)

func _input(event) -> void:
	if event.is_action_pressed("LeftClick"): #press mouse button 1 (left mouse button)
		setTileMap()
		var mousePos = CurentTileMap.getMousePos()
		if(pickedUp):
			print(mousePos)
			place(mousePos.x/8,mousePos.y/8)
			pickUp()
		elif Hovered:
			print(Hovered)
			pickUp()

func _process(delta: float) -> void:
	if pickedUp:
		position.x = get_global_mouse_position().x
		position.y = get_global_mouse_position().y

func _mouse_enter() -> void:
	Hovered = true

func _mouse_exit() -> void:
	Hovered = false

func addTimer(time):
	RemainingCooldown -= time
	if RemainingCooldown < 0:
		effect()
		RemainingCooldown = Cooldown

func effect():
	print("placeholder")

func pickUp():
	if pickedUp:
		pickedUp = false
	else:
		pickedUp = true
		if placed:
			for cell in shape:
				CurentTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,false)

func place(toX, toY):
	
	var canPlace = true
	print(currentMainCell)
	for cell in shape:
		var targetCell = CurentTileMap.getCell(cell.x+toX,cell.y+toY)
		if(targetCell == null):
			print("bla")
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
	
func setTileMap():
	var BPPos = BPTileMap.getMousePos()
	var InvPos  = InvTileMap.getMousePos()
	var BackpackCell = BPTileMap.getCell(BPPos.x/8,BPPos.y/8)
	var InvenoryCell = InvTileMap.getCell(InvPos.x/8,InvPos.y/8)
	if(BackpackCell != null):
		print("BP")
		CurentTileMap = BPTileMap
	else:
		print("Inv")
		CurentTileMap = InvTileMap
