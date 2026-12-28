extends Control
class_name Door

signal door_selected(door)

@onready var door = $Door
@onready var prize_img:Sprite2D = $Prize
@onready var arrow = $Arrow

const CAR = preload("uid://bxdyfl0tgqbw5")
const GOAT = preload("uid://b8iuncpatlcw")

var animations_disabled = false

var prize : String = "goat":
	set(value): 
		var img
		var img_scale
		match value:
			"car":
				img = CAR
				img_scale = 0.7
				if is_in_group("goat"):
					remove_from_group("goat")
				add_to_group("car")
			"goat":
				img = GOAT
				img_scale = 0.9
				if is_in_group("car"):
					remove_from_group("car")
				add_to_group("goat")
			_: 
				img = GOAT
				push_error("Prize set to invalid value: %s" %value)
				
		prize_img.texture = img
		prize_img.scale = img_scale * Vector2.ONE
		prize = value

var mouse_inside: bool = false

func _ready():
	add_to_group("door")
	arrow.hide()


func _unhandled_input(event):
	if event.is_action_pressed("click"):
		if mouse_inside:
			door_selected.emit(self)
func _on_door_mouse_entered():
	mouse_inside = true


func _on_door_mouse_exited():
	mouse_inside = false
	
func _show_arrow():
	arrow.show()
	
func _hide_arrow():
	arrow.hide()


func _open():
	if animations_disabled:
		return self
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(door,"scale",Vector2(-0.5,1),1)
	return self

func _close():
	if animations_disabled:
		return
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(door,"scale",Vector2(1,1),1)
