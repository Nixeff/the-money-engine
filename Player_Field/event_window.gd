extends Node2D

const popups = {"Mad": preload("res://Events/Popup_event_window/MadScientistsPopup.tscn"), "Mafia": preload("res://Events/Popup_event_window/MafiaPopup.tscn")}


func _ready() -> void:
	pass # Replace with function body.


func spawn_event(CID):
	var new_popup = popups[CID].instantiate()
	add_child(new_popup)
