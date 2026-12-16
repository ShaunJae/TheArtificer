class_name Person extends Interactable

@onready var nav_agent : NavigationAgent3D = $NavigationAgent3D
@onready var text_bubble : TextBubble = $SubViewport/Control

@onready var money_popup : PackedScene = preload("res://scenes/money_notif.tscn")

@onready var audio_player : AudioStreamPlayer3D = $AudioStreamPlayer3D

@onready var hats : Array[Node3D] = [$Hats/hat1, $Hats/hat2]

var goal_position : Node3D = null

var attributes : Array[float] = [0.5, 0.5, 0.5]

var is_moving : bool = false
var wants = "wand"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if randf() > 0.6:
		hats.pick_random().visible = true
	new_goal(Global.shop_counter)
	is_moving = true
	var rand_chance = randf()
	if rand_chance < .5:
		wants = "gem"
	elif rand_chance < .85:
		wants = "wand"
	elif rand_chance < 1:
		wants = "scroll"
	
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

func get_pre_line():
	if attributes.max() < 0.4:
		return [""].pick_random()
	if attributes[0] == attributes.max():
		return ["The warmth of your lamps are soothing.", "You could use a fireplace in here."].pick_random()
	if attributes[1] == attributes.max():
		return ["The weather is quite beautiful today.", "More sunlight would do here well."].pick_random()
	if attributes[2] == attributes.max():
		return ["Time passes us by sir.", " I need to cast an ice spell."].pick_random()
	pass

func calc_gold_multiplier(item : Item):
	if ["wand", "gem"].has(item.name):
		return 1
	var distance : float = sqrt(pow(attributes[0] - item.attributes[0], 2) + pow(attributes[1] - item.attributes[1], 2) + pow(attributes[2] - item.attributes[2], 2))
	print(1+clampf(tanh(4*(-distance+0.5)), -.25, 1))
	return 1+clampf(tanh(4*(-distance+0.5)), -.25, 1)

func take_item(item : Item) -> bool:
	if item.item_name == wants:
		text_bubble.write_text("Thanks heres some gold!")
		audio_player.play()
		var money_amount : int 
		if wants == "gem":
			money_amount = round(randi_range(3,5) * calc_gold_multiplier(item))
			Global.change_coins(money_amount) #4 cost
		if wants == "wand":
			money_amount = round(randi_range(6,8) * calc_gold_multiplier(item))
			Global.change_coins(money_amount) #6 cost
		if wants == "scroll":
			money_amount = randi_range(6,14)
			Global.change_coins(money_amount) #7 cost
		var new_money_popup : Label3D = money_popup.instantiate()
		get_tree().root.add_child(new_money_popup)
		new_money_popup.global_position = global_position + Vector3.UP * 1.5 + Vector3.LEFT * -1
		new_money_popup.text = "+$" + str(money_amount)
		$LeaveLimer.start()
		Global.change_customer_count(1)
		Global.customer_done()
		return true
	text_bubble.write_text("I don't want that! I want " + wants + "!")# + " with extra POOP?")
	return false

func new_goal(node : Node3D):
	goal_position = node
	is_moving = true
	nav_agent.target_position = goal_position.global_position

func reached_counter():
	text_bubble.write_text(get_pre_line() + " May I get a " + wants + " please?") #"Can I get a " + wants + " with extra POOP?" 
	text_bubble.visible = true
	Global.person_at_counter = self

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not nav_agent.is_target_reached() and is_moving:
		var positon_delta = nav_agent.get_next_path_position() - global_position
		global_position += positon_delta.normalized() * 3 * delta
		positon_delta.y = 0
		rotation.y = atan2(-positon_delta.x, -positon_delta.z) + PI
		global_position.y = 0


func _on_leave_limer_timeout() -> void:
	text_bubble.visible = false
	new_goal(Global.world_exit)


func _on_navigation_agent_3d_navigation_finished() -> void:
	is_moving = false
	if goal_position == Global.shop_counter:
		reached_counter()
	else:
		queue_free()
