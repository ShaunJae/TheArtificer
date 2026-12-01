class_name Holder extends Interactable

var held_item : Item = null
@export var accepted_item : String = "item"
@onready var place_location : Node3D = $PlaceLocation

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
