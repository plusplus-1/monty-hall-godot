extends Node2D


@onready var doors: HBoxContainer = $Doors
@onready var graph: Control = $GraphPercentage
@onready var text:RichTextLabel = $Text/Text_label

@onready var og_pos = text.global_position
var page_index = 0

signal goat_pressed
signal chosen
signal reset

var actions:Array[Callable]=[
	func():
		$Goat3.show()
		#$start_text.show()
		$Text.get_child(0).hide()
		$Text.get_child(1).hide()
		create_tween().tween_property(text,"scale",Vector2.ONE*2,0.2)
		create_tween().tween_property(text,"global_position",get_viewport_rect().get_center()-Vector2(400,250),0.2)
		doors.hide()
		for door in get_tree().get_nodes_in_group("door"):
			door._close(),
	func():
		$Goat3.hide()
		$start_text.hide()
		create_tween().tween_property(text,"scale",Vector2.ONE,0.2)
		await create_tween().tween_property(text,"global_position",og_pos,0.2).finished
		$Text.get_child(0).show()
		$Text.get_child(1).show()
		doors.show()
		for door in get_tree().get_nodes_in_group("door"):
			door._open()
		$Switch.hide()
		$Stay.hide()
		doors.selected_door = null
		for i in get_tree().get_nodes_in_group("door"):
			i._hide_arrow()
		,
	func():
		doors.shuffle_prizes()
		for door in get_tree().get_nodes_in_group("door"):
			door._close()
		await get_tree().create_timer(0.6).timeout
		,
	func(): 
		$Switch.hide()
		$Stay.hide(),
	func(): pass,
	func(): 
		doors._reset(),
		
	func():
		doors._hide_arrows(),
	func():$Goat.hide()
		,
	func(): 
		doors._reset()
		doors.shuffle_prizes()
		doors._on_door_selected(get_tree().get_nodes_in_group("goat").pick_random()._open())
		$Goat.show(),
	func(): doors.car_door._open(),
	func(): 
		doors._reset()
		doors.shuffle_prizes()
		doors._on_door_selected(get_tree().get_nodes_in_group("car")[0]._open())
		await goat_pressed
		if page_index != 10:
			return
		await get_tree().create_timer(1).timeout
		doors._open_all()
		,
	func():
		doors._on_door_selected(get_tree().get_nodes_in_group("car")[0]._open())
		await goat_pressed
		if page_index != 11:
			return
		await get_tree().create_timer(1).timeout
		doors._open_all(),
	func():
		_reset_count()
		$Start.hide()
		$Stop.hide()
		$GraphPercentage.hide()
		doors._reset()
		doors.shuffle_prizes()
		$Goat.show()
		await goat_pressed
		if page_index != 12:
			return
		$Goat.hide()
		$Switch.show()
		$Stay.show()
		await chosen
		if page_index != 12:
			return
		$Switch.hide()
		$Stay.hide()
		$Reset.show()
		await reset
		if page_index == 12:
			$Reset.hide()
			actions[12].call()
		,
	func():
		$Doors.show()
		$LotsDoors.hide()
		$Goat.hide()
		$Switch.hide()
		$Stay.hide()
		$Reset.hide()
		$GraphPercentage.show()
		$Start.show()
		$Stop.show()
		doors._reset()
		
		,
	func():
		_reset_count()
		$Start.hide()
		$Stop.hide()
		$GraphPercentage.hide()
		doors.hide()
		$LotsDoors.show(),
	func(): pass,
	func():
		$LotsDoors.show()
		$Car.hide()
		,
	func():
		$LotsDoors.hide()
		$Car.show(),
	func(): pass,
	func(): 
		$Car.show()
		$Goat2.hide(),
	func(): 
		$Car.hide()
		$Goat2.show(),
	func(): pass ,
	func(): 
		$Goat2.show()
		$End.hide()
		$Text/Next.show(),
	func(): 
		$Goat2.hide()
		$Text/Next.hide()
		$End.show(),
	func(): pass,
	]

var playing = false
var running = false
var first_slide = true

var switch_count:int = 0
var stay_count:int = 0
var count:int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Text/Text_label.connect("text_changed",_on_text_changed)
	await get_tree().physics_frame
	_on_text_changed(0)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and first_slide:
		text.index +=1

# Called every frame. 'delta' is the elapsed time since the previous frame.


func _run_auto():
	if running:
		return
	running = true
	doors._disable_anims()
	doors.mouse_filter=Control.MOUSE_FILTER_STOP
	doors.shuffle_prizes()
	doors._on_door_selected(get_tree().get_nodes_in_group("door").pick_random())
	doors.open_goat_door()
	if doors.switch(true):
		switch_count += 1
	else: stay_count += 1
	count += 1
	graph.update(count,switch_count,stay_count)
	doors._reset()
	running = false
	if playing:
		await get_tree().physics_frame
		_run_auto()
		return
	doors._enable_anims()
	doors.shuffle_prizes()
	doors.mouse_filter=Control.MOUSE_FILTER_PASS
	_reset_count()


func _on_text_changed(index):
	page_index = index
	if index!=0:
		first_slide = false
	else: first_slide = true
	if actions[index]:
		actions[index].call()


func _on_doors_door_selected() -> void:
	if page_index == 2:
		doors.open_goat_door()
		$Switch.show()
		$Stay.show()


func _on_doors_goat_opened(goat) -> void:
	goat_pressed.emit()
	
	


func _on_doors_chosen() -> void:
	chosen.emit()


func _on_reset_pressed() -> void:
	doors._reset()
	reset.emit()
	doors.shuffle_prizes()


func _on_start_pressed() -> void:
	playing = true
	_run_auto()
		
func _on_stop_pressed() -> void:
	playing = false
	
func _reset_count():
	playing = false
	switch_count = 0
	stay_count = 0
	count = 0
