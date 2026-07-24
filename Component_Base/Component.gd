extends StaticBody2D

var Hovered = false
var Active = false
var Cooldown
var RemainingCooldown
var BP
var Inv
var BPTileMap
var InvTileMap
var CurentTileMap
var CurentTileMapName
var Hitbox
var shape = [Vector2i(0,0)]
var placed = false
var pickedUp = false
var currentMainCell

func _enter_tree() -> void:
	BP = get_parent().get_parent().get_node("%Backpack")
	Inv = get_parent().get_parent().get_node("%Inventory")
	BPTileMap = BP.get_child(0)
	InvTileMap = Inv.get_child(0)
	CurentTileMap = InvTileMap
	CurentTileMapName = "InvMap"
	Cooldown = get_meta("Cooldown")
	RemainingCooldown = Cooldown
	setUpShape()
	var iniX = 0
	var iniY = 0
	while(!placed):
		if(place(iniX,iniY, true)):
			break
		iniX += 1
		if(iniX>6):
			iniX = 0
			iniY += 1
		if(iniY>6):
			queue_free()
			break

func setUpShape():
	print("Placeholder")

func _input(event) -> void:
	if event.is_action_pressed("LeftClick"): #press mouse button 1 (left mouse button)
		if(pickedUp):
			setTileMap()
			var mousePos = CurentTileMap.getMousePos()
			place(mousePos.x/2,mousePos.y/2)
			pickUp()
		elif Hovered:
			setTileMap()
			var mousePos = CurentTileMap.getMousePos()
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
	if(Active):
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

func place(toX, toY, initialPlace = false):
	var canPlace = true
	for cell in shape:
		if(CurentTileMap == InvTileMap):
			toX -= InvTileMap.position.x
			toY -= InvTileMap.position.y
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
		print(shape)
		for cell in shape:
			CurentTileMap.changeStatus(cell.x+toX,cell.y+toY,true)
			print(cell.x+toX)
			print(cell.y+toY)
			print("----")	
		var targetCell = CurentTileMap.getCell(toX,toY)
		position.x = targetCell.posX
		position.y = targetCell.posY
		placed = true

		return true
	elif !initialPlace:
		place(currentMainCell.x,currentMainCell.y)
		for cell in shape:
			CurentTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,true)

		return false
	else:
		return false

func setTileMap():
	var BPPos = BPTileMap.getMousePos()
	var InvPos  = InvTileMap.getMousePos()
	var BackpackCell = BPTileMap.getCell(BPPos.x/2,BPPos.y/2)
	var InvenoryCell = InvTileMap.getCell(InvPos.x/2,InvPos.y/2)
	if(BackpackCell != null):
		Active = true
		CurentTileMap = BPTileMap
		CurentTileMapName = "BPMap"
	else:
		Active = false
		CurentTileMap = InvTileMap
		CurentTileMapName = "InvMap"

func delete():
	for cell in shape:
		CurentTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,false)
	queue_free()

func getTileMap():
	return CurentTileMapName
