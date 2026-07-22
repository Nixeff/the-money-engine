extends Node

var BP
var BPTileMap

func _ready() -> void:
	BP = get_node("%Backpack")
	BPTileMap = BP.get_child(0)
	
	place(0,0,0,0)

func place(fromX, fromY, toX, toY):
	print(BPTileMap.getCell(toX,toY))
