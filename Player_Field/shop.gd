extends Node2D

var player
var Components
var ShopSlots = {}

func _ready() -> void:
	player = get_node("%Player")	
	Components = get_node("%Components")
	ShopSlots = {"1": get_node("Slot1"),"2":get_node("Slot2"),"3":get_node("Slot3")}
	setUpShops("Small",5,"Medium",10,"Large",20)

func setUpShops(item1,cost1,item2,cost2,item3,cost3):
	ShopSlots["1"].setUpShop(cost1,item1,[Vector2(0,1)])
	ShopSlots["2"].setUpShop(cost2,item2,[Vector2(0,1),Vector2(0,2)])
	ShopSlots["3"].setUpShop(cost3,item3,[Vector2(0,1),Vector2(0,2),Vector2(1,2),Vector2(1,1)])

func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Components.createComponent(ShopSlots["1"].getItem())
	player.takeMoney(ShopSlots["1"].getCost())

func _on_button_2_pressed() -> void:
	Components.createComponent(ShopSlots["2"].getItem())
	player.takeMoney(ShopSlots["2"].getCost())

func _on_button_3_pressed() -> void:
	Components.createComponent(ShopSlots["3"].getItem())
	player.takeMoney(ShopSlots["3"].getCost())
