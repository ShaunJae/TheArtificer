class_name Person extends Interactable

@onready var nav_agent : NavigationAgent3D = $NavigationAgent3D
@onready var text_bubble : TextBubble = $SubViewport/Control

var goal_position : Node3D = null

var is_moving : bool = false
var wants = "wand"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_goal(Global.shop_counter)
	is_moving = true
	var rand_chance = randf()
	if rand_chance < .5:
		wants = "gem"
	elif rand_chance < .8:
		wants = "wand"
	elif rand_chance < 1:
		wants = "scroll"

func take_item(item : Item) -> bool:
	if item.item_name == wants:
		text_bubble.write_text("Thanks heres some gold!")
		if wants == "gem":
			Global.change_coins(randi_range(3,7)) #4 cost
		if wants == "wand":
			Global.change_coins(randi_range(6,9)) #5 cost
		if wants == "scroll":
			Global.change_coins(randi_range(7,13)) #7 cost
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
	text_bubble.write_text("Hello Artificer, may I get a " + wants + " please?") #"Can I get a " + wants + " with extra POOP?" 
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
