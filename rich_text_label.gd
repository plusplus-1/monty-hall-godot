extends RichTextLabel




func _on_meta_clicked(meta: Variant) -> void:
	print("añsdlkjf")
	OS.shell_open(str(meta))
