extends Control
class_name Door

signal door_selected(door)

@onready var door = $Door
@onready var prize_img:TextureRect = $Prize
@onready var arrow = $Arrow

const CAR = preload("uid://bxdyfl0tgqbw5")
const GOAT = preload("uid://b8iuncpatlcw")


var prize : String = "goat":
	set(value): 
		var img
		match value:
			"car":
				img = CAR
				self.add_to_group("car")
			"goat":
				img = GOAT
				self.add_to_group("goat")
			_: 
				img = GOAT
				push_error("Prize set to invalid value: %d" %value)
		prize_img.texture = img

var mouse_inside: bool = false

func _ready():
	add_to_group("door")
	arrow.hide()


func _unhandled_input(event):
	if event.is_action_pressed("click"):
		print("click")
		if mouse_inside:
			print("asdñkjf")
			door_selected.emit(self)
	if event.is_action_pressed("ui_accept"):
		_open()
func _on_door_mouse_entered():
	mouse_inside = true
	print(name, "entered")


func _on_door_mouse_exited():
	mouse_inside = false
	print(name, "exited")
	
func _show_arrow():
	arrow.show()
	
func _hide_arrow():
	arrow.hide()


func _open():
	var tween = create_tween()
	tween.tween_property(door,"scale",Vector2(-1,1),1)
	return self
