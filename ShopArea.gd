extends Node2D

var cost
var item
var visual
var displayLocation
var displayCost

func setUpShop(costIn, itemIn, visualIn):
	cost = costIn
	item = itemIn
	visual = visualIn
	displayLocation = get_child(0)
	displayCost = get_child(2)
	renderItem()
	displayCost.text = str(cost)

func renderItem():
	for cell in visual:
		displayLocation.set_cell(0, Vector2(cell.x,cell.y), 0, Vector2i(0,0), 0)

func clearDisplay():
	print("soonTM")

func getCost():
	return cost

func getItem():
	return item
