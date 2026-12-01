extends Node

var day : int = 0
var day_customer_counts : Array[int] = [5,7,9]

var day_customers : int = 5
var served : int = 0

var player : Player
var person_at_counter : Person
var gui : GUI
var coins : int = 0

var mailman : Mailman 

var shop_counter : Node3D 
var world_exit : Node3D 
var customer_spawn : Node3D
var mailman_spot : Node3D

var item_crate : Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_coins(value : int):
	coins += value
	gui.update_coins(coins)

func change_customer_count(value : int):
	served += value
	gui.update_progress(served, day_customers)
	if served == day_customers:
		day += 1
		gui.day_transition()
		if day == 3:
			gui.show_gameover()
			pass

func customer_done():
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = 7
	timer.start()
	timer.one_shot = true
	timer.timeout.connect(spawn_customer)

func spawn_customer():
	var new_customer : Node3D = preload("res://scenes/person.tscn").instantiate()
	get_tree().root.add_child(new_customer)
	new_customer.global_position = customer_spawn.global_position

func order_materials(order_items : Array[String], cost : int):
	change_coins(-1 * cost)
	mailman.call_mailman(order_items)

func spawn_order(order : Array[String]):
	for item in order:
		print("its spawning " + item)
		if item == "gem":
			var new_item : Node3D = preload("res://scenes/gem.tscn").instantiate()
			Global.item_crate.add_child(new_item)
			new_item.position += Vector3(randf_range(-.75,.75), randf_range(0.1, 0.5), randf_range(-.4,.4))
			new_item.rotation_degrees += Vector3(randf_range(0,360), randf_range(0,360), randf_range(0,360))
		if item == "wand":
			var new_item : Node3D = preload("res://scenes/stick.tscn").instantiate()
			Global.item_crate.add_child(new_item)
			new_item.position += Vector3(randf_range(-.75,.75), randf_range(0.1, 0.5), randf_range(-.4,.4))
			new_item.rotation_degrees += Vector3(randf_range(0,360), randf_range(0,360), randf_range(0,360))
		if item == "scroll":
			var new_item : Node3D = preload("res://scenes/scroll.tscn").instantiate()
			Global.item_crate.add_child(new_item)
			new_item.position += Vector3(randf_range(-.75,.75), randf_range(0.1, 0.5), randf_range(-.4,.4))
			new_item.rotation_degrees += Vector3(randf_range(0,360), randf_range(0,360), randf_range(0,360))
