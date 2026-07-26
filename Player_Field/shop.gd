extends Node2D

var player
var Components
var ShopSlots = {}
var FILE_PATH = "res://Json/Component_stats.json"
var Shopitems
var Common = []
var Rare = []
var Progressbar

func _ready() -> void:
	JsonOpener()
	player = get_node("%Player")	
	Components = get_node("%Components")
	ShopSlots = {"1": get_node("Slot1"),"2":get_node("Slot2"),"3":get_node("Slot3")}
	Progressbar = get_node("ProgressBar")
	for item in Shopitems:
		if item["Rarity"] == "Rare":
			Rare.append(item)
		else:
			Common.append(item)
	
	setUpShops(roleRarity(),roleRarity(),roleRarity())

func _process(delta: float) -> void:
	if Progressbar.value > 0:
		Progressbar.value -= 10*delta

func setUpShops(item1,item2,item3): ## example of Item = {"Name":"Small","Cost":5,"Shape":[Vector2(0,1)]}
	ShopSlots["1"].setUpShop(item1["Name"],item1["Cost"],item1["Shape"])
	ShopSlots["2"].setUpShop(item2["Name"],item2["Cost"],item2["Shape"])
	ShopSlots["3"].setUpShop(item3["Name"],item3["Cost"],item3["Shape"])
	Progressbar.value = 100

func roleRarity():
	var Rarity = randi_range(1,10)
	var item
	if Rarity >= 8:
		item = Rare[randi_range(0,2)]
	else:
		item = Common[randi_range(0,2)]
	return item

func JsonOpener():
	var json = JSON.new()
	var file = FileAccess.open(FILE_PATH, FileAccess.READ)
	var json_text = file.get_as_text()
	file.close()

	var error = json.parse(json_text)
	if error == OK:
		var data_received = json.data
		if typeof(data_received) == TYPE_ARRAY:
			Shopitems = data_received
		else:
			print("Unexpected Data")
	else:
		print("JSON Prase Error: ", json.get_error_message(), " in ", json_text)

func toggelShowShop():
	if(visible):
		visible = false
	else:
		visible = true
		setUpShops(roleRarity(),roleRarity(),roleRarity())

func _on_button_pressed() -> void:
	if(player.payMoney(ShopSlots["1"].getCost())):
		Components.createComponent(ShopSlots["1"].getItem())
		ShopSlots["1"].clearDisplay()

func _on_button_2_pressed() -> void:
	if player.payMoney(ShopSlots["2"].getCost()):
		Components.createComponent(ShopSlots["2"].getItem())
		ShopSlots["2"].clearDisplay()

func _on_button_3_pressed() -> void:
	if player.payMoney(ShopSlots["3"].getCost()):
		Components.createComponent(ShopSlots["3"].getItem())
		ShopSlots["3"].clearDisplay()
