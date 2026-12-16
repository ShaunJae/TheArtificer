class_name ChipStation extends Station

@onready var holder : Holder = $Slot1

@onready var red_label : Label3D = $Red
@onready var green_label : Label3D = $Green
@onready var blue_label : Label3D = $Blue
@onready var chips : Label3D = $Chips



func update_text():
	red_label.text = str(roundf(holder.held_item.attributes[0]*100)/100)
	green_label.text = str(roundf(holder.held_item.attributes[1]*100)/100)
	blue_label.text = str(roundf(holder.held_item.attributes[2]*100)/100)
	chips.text = "Chips remaining: " + str(holder.held_item.chips_remaining) + "\nPress Enter here to chip"
	print(holder.held_item.attributes)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	holder.item_changed.connect(update_text)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
