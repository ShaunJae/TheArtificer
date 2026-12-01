class_name Mailman extends Interactable

@onready var nav_agent : NavigationAgent3D = $NavigationAgent3D
@onready var text_bubble : TextBubble = $SubViewport/Control

var goal_position : Node3D = null

var is_moving : bool = false

var order : Array[String]

func _ready() -> void:
	Global.mailman = self
	var vp_texture : ViewportTexture = $BubbleSprite.texture
	vp_texture.viewport_path = $SubViewport.get_path()

# Called when the node enters the scene tree for the first time.
func call_mailman(order_items : Array[String]):
	print("called")
	new_goal(Global.mailman_spot)
	order = order_items
	is_moving = true

func new_goal(node : Node3D):
	goal_position = node
	is_moving = true
	nav_agent.target_position = goal_position.global_position

func reached_counter():
	text_bubble.write_text("Mailman here, your order is in this crate on the floor.")
	$LeaveLimer.start()
	Global.spawn_order(order)
	text_bubble.visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not nav_agent.is_target_reached() and is_moving:
		var positon_delta = nav_agent.get_next_path_position() - global_position
		global_position += positon_delta.normalized() * 3 * delta
		positon_delta.y = 0
		rotation.y = atan2(-positon_delta.x, -positon_delta.z) + PI
		global_position.y = 0

func _on_navigation_agent_3d_target_reached() -> void:
	is_moving = false
	if goal_position == Global.mailman_spot:
		reached_counter()
		var positon_delta = Vector3.ZERO - global_position
		rotation.y = atan2(-positon_delta.x, -positon_delta.z) + PI


func _on_leave_limer_timeout() -> void:
	text_bubble.visible = false
	new_goal(Global.world_exit)
