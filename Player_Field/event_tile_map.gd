extends TileMap

var Dic = {}

func getCell(X,Y):
	return(Dic.get(str(Vector2(X,Y))))
	
func getMousePos():
	var gMousePosition = get_global_mouse_position()
	return local_to_map(Vector2i(gMousePosition.x-global_position.x, gMousePosition.y-global_position.y))
	
func changeStatus(X,Y,isFull):
	Dic[str(Vector2(X,Y))].isFull = isFull
	

func _ready() -> void:
	visible = false
	for x in 2:
		for y in 3:
			Dic[str(Vector2(x,y))] = {
					"isFull": false,
					"posX": x*64,
					"posY": y*64
				}
			set_cell(0, Vector2(x,y), 0, Vector2i(0,0), 0)
