extends Node2D

var player
var Components
var ShopSlots = {}

func _ready() -> void:
	player = get_node("%Player")	
	Components = get_node("%Components")
	ShopSlots = {"1": get_node("Slot1"),"2":get_node("Slot2"),"3":get_node("Slot3")}
	setUpShops({"Name":"Small","Cost":5,"Shape":[Vector2(0,1)]},{"Name":"Medium","Cost":10,"Shape":[Vector2(0,1),Vector2(0,2)]},{"Name":"Large","Cost":20,"Shape":[Vector2(0,1),Vector2(0,2),Vector2(1,2),Vector2(1,1)]})

func setUpShops(item1,item2,item3): ## example of Item = {"Name":"Small","Cost":5,"Shape":[Vector2(0,1)]}
	ShopSlots["1"].setUpShop(item1["Name"],item1["Cost"],item1["Shape"])
	ShopSlots["2"].setUpShop(item2["Name"],item2["Cost"],item2["Shape"])
	ShopSlots["3"].setUpShop(item3["Name"],item3["Cost"],item3["Shape"])

func toggelShowShop():
	if(visible):
		visible = false
	else:
		visible = true

func _on_button_pressed() -> void:
	Components.createComponent(ShopSlots["1"].getItem())
	player.takeMoney(ShopSlots["1"].getCost())

func _on_button_2_pressed() -> void:
	Components.createComponent(ShopSlots["2"].getItem())
	player.takeMoney(ShopSlots["2"].getCost())

func _on_button_3_pressed() -> void:
	Components.createComponent(ShopSlots["3"].getItem())
	player.takeMoney(ShopSlots["3"].getCost())
