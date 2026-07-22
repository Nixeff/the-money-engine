extends TileMap

var GridSize = 4
var Dic = {}

func getCell(X,Y):
	return(Dic.get(str(Vector2(X,Y))))

func _ready() -> void:
	for x in GridSize:
		for y in GridSize:
			Dic[str(Vector2(x,y))] = {
					"Type": "Empty"
				}
			set_cell(0, Vector2(x,y), 0, Vector2i(0,0), 0)
	print(Dic)

func _process(delta: float) -> void:
	var tile = local_to_map(get_global_mouse_position())
	
	if Dic.has(str(tile)):
		set_cell(1,tile, 1, Vector2i(0,0), 0)
