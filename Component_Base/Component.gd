extends StaticBody2D

var Hovered = false
var Active = false
var ActiveEvent = null
var Cooldown
var RemainingCooldown
var HasCooldown = false
var BP
var Inv
var EV
var BPTileMap
var InvTileMap
var EventTileMap
var CurentTileMap
var CurentTileMapName
var Hitbox
var shape = [Vector2i(0,0)]
var toolTip
var placed = false
var pickedUp = false
var currentMainCell
var produceNotification
var amount = 0
var player

func _enter_tree() -> void:
	toolTip = get_parent().get_parent().get_node("%Tooltip")
	BP = get_parent().get_parent().get_node("%Backpack")
	Inv = get_parent().get_parent().get_node("%Inventory")
	EV = get_parent().get_parent().get_node("%EventBord")
	player = get_parent().get_parent().get_node("%Player")
	produceNotification = preload("res://ProduceNotification.tscn")
	BPTileMap = BP.get_child(0)
	InvTileMap = Inv.get_child(0)
	EventTileMap = EV.get_child(0)
	CurentTileMap = InvTileMap
	CurentTileMapName = "InvMap"
	Cooldown = get_meta("Cooldown")
	if Cooldown >0:
		HasCooldown = true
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
	pass
	
func showProduceNotification():
	add_child(produceNotification.instantiate())
	player.addToTotalMoneyEarned(amount)

func getAmount():
	return amount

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
	toolTip.changeVisibility(true)
	toolTip.setUp(get_meta("Title", "Unamed"),get_meta("Desc", "Desc"))
	Hovered = true

func _mouse_exit() -> void:
	toolTip.changeVisibility(false)
	Hovered = false

func addTimer(time):
	if(Active && HasCooldown):
		RemainingCooldown -= time
		if RemainingCooldown < 0:
			effect(check())
			RemainingCooldown = Cooldown

func getName():
	print(name)

func check(origin = {}):
	var modifier = {"MoneyGainModifier": 0}
	if(origin.is_empty()):
		get_parent().checkForTheBigOne()
		var sorrundingCheck = [{"x":1,"y":0},{"x":0,"y":1},{"x":-1,"y":0},{"x":0,"y":-1}]
		
		for cell in shape:
			for surrondingCell in sorrundingCheck:
				var targetCell = CurentTileMap.getCell(currentMainCell.x+cell.x+surrondingCell.x,currentMainCell.y+cell.y+surrondingCell.y)
				
				if targetCell != null:
					var querrySelect = PhysicsPointQueryParameters2D.new()
					querrySelect.collide_with_areas = true
					querrySelect.collide_with_bodies = true
					querrySelect.position = Vector2(targetCell.posX+20,targetCell.posY+20)
					var area = get_world_2d().direct_space_state
					
					var colliding = area.intersect_point(querrySelect)
					if(!colliding.is_empty()):
						var result = colliding[0]
						if result["collider"].get_instance_id() != get_instance_id():
							var temp = result["collider"].check({"Size":len(shape),"Cooldown":Cooldown})
							modifier.MoneyGainModifier += temp.get("MoneyGainModifier",0)
	else:
		return modifier
	return modifier

func effect(modifier):
	pass

func pickUp():
	if pickedUp:
		pickedUp = false
	else:
		pickedUp = true
		if placed:
			for cell in shape:
				CurentTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,false)

func place(toX, toY, initialPlace = false, returnToOrigin = false):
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
			canPlace = false
			break
		else:
			pass
	
	if canPlace:
		currentMainCell = Vector2i(toX,toY)
		for cell in shape:
			CurentTileMap.changeStatus(cell.x+toX,cell.y+toY,true)
		var targetCell = CurentTileMap.getCell(toX,toY)
		position.x = targetCell.posX
		position.y = targetCell.posY
		placed = true

		return true
	elif !initialPlace && !returnToOrigin:
		place(currentMainCell.x,currentMainCell.y, false, true)
		for cell in shape:
			CurentTileMap.changeStatus(cell.x+currentMainCell.x,cell.y+currentMainCell.y,true)
		return false
	elif initialPlace && !returnToOrigin:
		return false
	elif returnToOrigin:
		amount = get_meta("Cost",0)
		player.addMoney(amount)
		queue_free()
		return false

func setTileMap():
	var BPPos = BPTileMap.getMousePos()
	var InvPos  = InvTileMap.getMousePos()
	var EVPos = EventTileMap.getMousePos()
	var BackpackCell = BPTileMap.getCell(BPPos.x/2,BPPos.y/2)
	var InvenoryCell = InvTileMap.getCell(InvPos.x/2,InvPos.y/2)
	var EventCell = EventTileMap.getCell(EVPos.x/2,EVPos.y/2)
	if(EventCell != null):
		if ActiveEvent != null:
			ActiveEvent.Activate(self)
			queue_free()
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

func changeActiveEvent(Event):
	if ActiveEvent == null:
		ActiveEvent = Event
	elif ActiveEvent == Event:
		ActiveEvent = null
