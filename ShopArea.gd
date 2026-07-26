extends Node2D

var cost
var item
var visual
var displayLocation
var displayCost
var displayName

func setUpShop(itemIn,costIn,visualIn):
	cost = costIn
	item = itemIn
	visual = visualIn
	displayLocation = get_child(0)
	displayCost = get_child(2)
	displayName = get_child(3)
	renderItem()
	displayCost.text = str(cost)
	displayName.text = itemIn 
	visible = true

func renderItem():
	for cell in visual:
		displayLocation.set_cell(0, Vector2(cell[0],cell[1]), 0, Vector2i(0,0), 0)

func clearDisplay():
	print("soonTM")
	displayLocation.clear()
	visible = false

func getCost():
	return cost

func getItem():
	return item
