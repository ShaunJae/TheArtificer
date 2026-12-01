class_name TextBubble extends Control

@export var label : RichTextLabel

func write_text(text : String):
	label.text = text

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
