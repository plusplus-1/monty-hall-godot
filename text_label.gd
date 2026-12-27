extends RichTextLabel

const MONTY_HALL_SCRIPT = "res://Monty hall script.md"
var whole_text
var paragraphs
var index: int = 2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	var archivo = FileAccess.open(MONTY_HALL_SCRIPT, FileAccess.READ)
	whole_text = archivo.get_as_text()
	
	paragraphs = whole_text.split("\n")
	
	text = paragraphs[index]
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
