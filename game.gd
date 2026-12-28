extends Node2D


@onready var doors: HBoxContainer = $Doors
@onready var graph: Control = $GraphPercentage

var playing = false
var running = false

var switch_count:int = 0
var stay_count:int = 0
var count:int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Text/Text_label.connect("text_changed",_on_text_changed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_left"):
		playing = true
		_run_auto()
	elif event.is_action_pressed("ui_right"):
		playing = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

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


func _on_text_changed()
