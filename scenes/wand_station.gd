class_name WandStation extends Station

@onready var stick_holder : Holder = $Slot1
@onready var gem_holder : Holder = $Slot2

@onready var wand_scene : PackedScene = preload("res://scenes/wand.tscn")

func combine_items():
	if stick_holder.held_item != null and gem_holder.held_item != null:
		audio_player.play()
		stick_holder.held_item.queue_free()
		gem_holder.held_item.queue_free()
		var new_wand : Item = wand_scene.instantiate()
		stick_holder.add_child(new_wand)
		stick_holder.held_item = new_wand
		new_wand.attributes = gem_holder.held_item.attributes
		gem_holder.held_item == null
		stick_holder.held_item.rotation = Vector3.ZERO
		stick_holder.held_item.position = Vector3.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
