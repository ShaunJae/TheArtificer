class_name Item extends Interactable

@export var item_name : String = "item"
@onready var audio_player : AudioStreamPlayer3D = $ItemSound

var attributes : Array[float] = [0.5, 0.5, 0.5]
var chips_remaining : int = 3

func play_sound():
	audio_player.play(0.3)

func _ready() -> void:
	var desire : float = 1
	var attr_to_add : Array[int] = [0, 1, 2]
	
	var choice : int = attr_to_add.pick_random()
	attr_to_add.erase(choice)
	attributes[choice] = desire * randf()
	desire -= attributes[choice]
	
	choice = attr_to_add.pick_random()
	attr_to_add.erase(choice)
	attributes[choice] = desire * randf()
	desire -= attributes[choice]
	
	choice = attr_to_add.pick_random()
	attr_to_add.erase(choice)
	attributes[choice] = desire
	desire -= attributes[choice]

func chip_item():
	if item_name != "gem":
		return
	
	var attribute_to_remove : int = randi_range(0, 2)
	var attribute_to_add : int = randi_range(0, 2)
	
	var precent_to_transfer : float = randf_range(0.2,0.5)
	var transfer_amount : float = attributes[attribute_to_remove] * precent_to_transfer
	
	attributes[attribute_to_remove] -= transfer_amount
	attributes[attribute_to_add] = clamp(attributes[attribute_to_add] + transfer_amount, 0, 1)
	
	chips_remaining -= 1
