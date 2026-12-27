extends HBoxContainer

var selected_door: Door = null
var opened_door:Door = null

var door_opened: bool = false

@onready var doors: Array= get_tree().get_nodes_in_group("door")
# Called when the node enters the scene tree for the first time.
func _ready():
	shuffle_prizes()
	for door in get_children():
		if door in doors and door.has_signal("door_selected"):
			door.connect("door_selected", _on_door_selected)



func _on_door_selected(door):
	if door_opened:
		return
	selected_door = door
	print(selected_door)
	for i in doors:
		i._hide_arrow()
	selected_door._show_arrow()


func shuffle_prizes():
	var car_index = randi_range(0,doors.size()-1)
	var car_door:Door = doors[car_index]
	car_door.prize = "car"
	
	var goat_1 = doors[(car_index + 1) % doors.size()]
	var goat_2 = doors[(car_index - 1 + doors.size()) % doors.size()]
	

	goat_1.prize = "goat"
	goat_2.prize = "goat"
	

func open_goat_door():
	door_opened = true
	
	var goats:Array = get_tree().get_nodes_in_group("goat")
	
	if selected_door in goats:
		goats.erase(selected_door)
	opened_door = goats.pick_random()._open()


func _on_button_pressed():
	if door_opened:
		return
	open_goat_door()
