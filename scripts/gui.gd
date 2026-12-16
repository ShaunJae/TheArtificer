class_name GUI extends Control

@onready var shop : Control = $Shop
@onready var pause : Control = $Pause
@onready var credits : Control = $Credits

func show_gameover():
	$Gameover.visible = true

func update_progress(done : int, total : int):
	$MarginContainer/DayProgress/VBoxContainer/ProgressBar.value = float(done) / float(total) * 100
	$MarginContainer/DayProgress/VBoxContainer/ProgressBar/Label.text = str(done) + " / " + str(total)
	$MarginContainer/DayProgress/VBoxContainer/Label.text = "Day " + str(Global.day + 1) + " Progress"

func update_coins(amount : int):
	$MarginContainer/PanelContainer/HBoxContainer/Label.text = str(amount)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.gui = self
	update_coins(0)
	update_progress(Global.served, Global.day_customers)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func toggle_shop():
	if shop.visible:
		set_shop_state(false)
	else:
		set_shop_state(true)

func set_shop_state(state : bool):
	if state:
		shop.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		shop.visible = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		order = []
		total_cost = 0
		$Shop/VBoxContainer/Button.text = "Place Order for $" + str(total_cost) + "\nExit to cancel"

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE and event.is_released():
			if shop.visible == true:
				set_shop_state(false)
			elif credits.visible:
				credits.visible = false
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			else:
				if pause.visible:
					pause.visible = false
					Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
				else:
					pause.visible = true
					Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		if event.keycode == KEY_E and event.is_released() and $Intro.visible:
			$Intro.visible = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func day_transition():
	var tween = create_tween()
	tween.tween_property($DayComplete, "modulate", Color(1.0, 1.0, 1.0, 1.0), 3)
	tween.tween_property($Fade, "modulate", Color(0,0,0,1), 3)
	tween.tween_property($Fade, "modulate", Color(0,0,0,1), 2)
	tween.tween_property($DayComplete, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.5)
	tween.tween_property($Fade, "modulate", Color(0,0,0,0), 1)
	Global.served = 0
	if Global.day > Global.day_customer_counts.size():
		Global.day_customers = 9
	else:
		Global.day_customers = Global.day_customer_counts[Global.day]
	update_progress(0, Global.day_customer_counts[Global.day])

var order : Array[String] = []
var total_cost : int = 0

func add_gem() -> void:
	order.append("gem")
	total_cost += 4
	$Shop/VBoxContainer/Button.text = "Place Order for $" + str(total_cost) + "\nExit to cancel"
	
func add_wand() -> void:
	order.append("wand")
	total_cost += 2
	$Shop/VBoxContainer/Button.text = "Place Order for $" + str(total_cost) + "\nExit to cancel"

func add_scroll() -> void:
	order.append("scroll")
	total_cost += 7
	$Shop/VBoxContainer/Button.text = "Place Order for $" + str(total_cost) + "\nExit to cancel"


func send_order() -> void:
	if total_cost != 0:
		Global.order_materials(order, total_cost)
	set_shop_state(false)


func _on_quit_pressed() -> void:
	pause.visible = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _on_resume_pressed() -> void:
	pause.visible = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _on_credits_pressed() -> void:
	credits.visible = true
	pause.visible = false
