extends TileMap

var GridSize = 3
var Dic = {}

func getCell(X,Y):
	return(Dic.get(str(Vector2(X,Y))))
	
func getMousePos():
	return local_to_map(get_global_mouse_position())
	
func changeStatus(X,Y,isFull):
	Dic[str(Vector2(X,Y))].isFull = isFull
	

func _ready() -> void:
	for x in GridSize:
		for y in GridSize:
			Dic[str(Vector2(x,y))] = {
					"isFull": false,
					"posX": get_parent().position.x+x*128,
					"posY": get_parent().position.y+y*128
				}
			set_cell(0, Vector2(x,y), 0, Vector2i(0,0), 0)
