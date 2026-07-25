extends TileMap

var GridSize = 5
var Dic = {}

func getCell(X,Y):
	return(Dic.get(str(Vector2(X,Y))))
	
func getMousePos():
	var gMousePosition = get_global_mouse_position()
	return local_to_map(Vector2i(gMousePosition.x-global_position.x, gMousePosition.y-global_position.y))
	
func changeStatus(X,Y,isFull):
	var targetCell = Dic.get((str(Vector2(X,Y))), null)
	if targetCell == null:
		return
	targetCell.isFull = isFull
	

func _ready() -> void:
	for x in GridSize:
		for y in GridSize:
			Dic[str(Vector2(x,y))] = {
					"isFull": false,
					"posX": get_parent().position.x+(x*64),
					"posY": get_parent().position.y+(y*64)
				}
			set_cell(0, Vector2(x,y), 0, Vector2i(0,0), 0)
