extends HBoxContainer

var selected_door: Door = null
var goat_door:Door = null
var car_door:Door = null

signal goat_opened(goat)
var door_opened: bool = false
var choice_made:bool = false

signal door_selected
signal chosen

@onready var doors: Array= get_tree().get_nodes_in_group("door")
# Called when the node enters the scene tree for the first time.
func _ready():
	shuffle_prizes()
	for door in get_children():
		if door in doors and door.has_signal("door_selected"):
			door.connect("door_selected", _on_door_selected)

func _disable_anims():
	for door in doors:
		door.animations_disabled = true
	
func _enable_anims():
	for door in doors:
		door.animations_disabled = false


func _on_door_selected(door):
	if door_opened:
		return
	selected_door = door
	print(selected_door)
	for i in doors:
		i._hide_arrow()
	selected_door._show_arrow()
	door_selected.emit()


func shuffle_prizes():
	var car_index = randi_range(0,doors.size()-1)
	car_door = doors[car_index]
	car_door.prize = "car"
	
	var goat_1 = doors[(car_index + 1) % doors.size()]
	var goat_2 = doors[(car_index - 1 + doors.size()) % doors.size()]
	

	goat_1.prize = "goat"
	goat_2.prize = "goat"
	

func open_goat_door():
	if selected_door == null:
		return
	door_opened = true
	
	var goats:Array = get_tree().get_nodes_in_group("goat")
	
	if selected_door in goats:
		goats.erase(selected_door)
	goat_door = goats.pick_random()._open()
	goat_opened.emit(goat_door)
	
func switch(switched):
	if not door_opened or choice_made:
		return
	
	
	choice_made = true
	
	var aux = doors.duplicate()
	aux.erase(goat_door)
	if switched:
		
		aux.erase(selected_door)
		
		return aux[0]._open() == car_door
	if not switched:
		print(selected_door)
		return selected_door._open() == car_door
		
func _reset():
	selected_door = null
	goat_door  = null
	car_door = null

	door_opened = false
	choice_made = false
	
	for i in get_tree().get_nodes_in_group("door"):
			i._hide_arrow()
			i._close()
	
	for door in doors:
		door._close()
		door.remove_from_group("car")
		door.remove_from_group("goat")
	
	shuffle_prizes()
	
func _on_button_pressed():
	if door_opened:
		return
	open_goat_door()


func _on_button_2_pressed() -> void:
	switch(true)
	chosen.emit()

func _on_button_3_pressed() -> void:
	switch(false)
	chosen.emit()
	
func _open_all():
	for i in doors:
		i._open()
func _close_all():
	for i in doors:
		i._close()
func _hide_arrows():
	for i in doors:
		i._hide_arrow()
