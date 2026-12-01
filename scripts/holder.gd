class_name Holder extends Interactable

signal item_changed()

var held_item : Item = null
@export var accepted_item : Array[String] = []
@onready var place_location : Node3D = $PlaceLocation

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func it_changed():
	item_changed.emit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
