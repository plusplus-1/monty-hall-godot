extends Node2D


@onready var doors: HBoxContainer = $Doors

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _run_auto():
	doors.shuffle_prizes()
	doors._on_door_selected(doors.get_tree().get_nodes_in_group("doors").pick_random())
	
