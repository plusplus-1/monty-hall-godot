extends RichTextLabel

const MONTY_HALL_SCRIPT = "res://Monty hall script.md"
var whole_text
var paragraphs

signal text_changed(index)

var index: int = 0:
	set(value):
		index = clamp(value,0,paragraphs.size() - 1)
# Called when the node enters the scene tree for the first time.

@onready var modulate_og = modulate

func _ready() -> void:
	pass # Replace with function body.
	var archivo = FileAccess.open(MONTY_HALL_SCRIPT, FileAccess.READ)
	whole_text = archivo.get_as_text()
	
	paragraphs = whole_text.split("\n")
	
	
	text = paragraphs[index]
	get_parent().get_child(0).hide()
	get_parent().get_child(1).hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func update_text():
	var tween = create_tween()
	tween.tween_property(self,"modulate",Color(modulate.r,modulate.g,modulate.b,0),0.2)
	await tween.finished
	text = paragraphs[index]
	tween.stop()
	create_tween().tween_property(self,"modulate",modulate_og,0.2)
	text_changed.emit(index)
	
func _on_next_pressed() -> void:
	index += 1
	update_text()

func _on_prev_pressed() -> void:
	index -= 1
	update_text()
