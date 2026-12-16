class_name Player extends CharacterBody3D

@onready var camera : Camera3D = $Camera3D
@onready var pickup_ray : RayCast3D = $Camera3D/RayCast3D
@onready var hand_position : Node3D = $Camera3D/Holding
@export var sensitivity : float = 0.001

var held_item : Item = null

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

func _ready() -> void:
	Global.player = self

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var rotation_delta : Vector2 = event.relative * sensitivity
		rotation.y = lerp(rotation.y, rotation.y - rotation_delta.x, 0.9)
		camera.rotation.x = lerp(camera.rotation.x, clampf(camera.rotation.x - rotation_delta.y, -PI/2, PI/2), 0.9)
	if event is InputEventKey:
		if event.keycode == KEY_TAB and event.is_released():
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE else Input.MOUSE_MODE_VISIBLE
		if event.keycode == KEY_E and event.is_released():
			pickup_ray.force_raycast_update()
			var collider : CollisionObject3D = pickup_ray.get_collider()
			if collider != null:
				if collider is Item and held_item == null:
					held_item = collider
					held_item.play_sound()
					held_item.reparent(hand_position)
					held_item.rotation = Vector3.ZERO
					held_item.position = Vector3.ZERO
				if collider is Person and held_item != null:
					if collider.take_item(held_item):
						held_item.queue_free()
						held_item = null
					else:
						pass
				if collider.name == "Lectern":
					Global.gui.toggle_shop()
				if collider is Holder:
					if held_item != null and (collider.accepted_item.has(held_item.item_name) or collider.accepted_item.has("any")) and collider.held_item == null:
						held_item.reparent(collider.place_location)
						held_item.play_sound()
						held_item.rotation = Vector3.ZERO
						held_item.position = Vector3.ZERO
						collider.held_item = held_item
						collider.it_changed()
						held_item = null
					elif held_item == null and collider.held_item != null:
						collider.held_item.reparent(hand_position)
						held_item = collider.held_item
						held_item.play_sound()
						collider.held_item = null
						held_item.rotation = Vector3.ZERO
						held_item.position = Vector3.ZERO
		if event.keycode == KEY_ENTER and event.is_released():
			pickup_ray.force_raycast_update()
			var collider : CollisionObject3D = pickup_ray.get_collider()
			if collider != null:
				if collider is Station:
					if collider is ChipStation:
						if collider.holder.held_item != null and collider.holder.held_item.chips_remaining > 0:
							collider.holder.held_item.chip_item()
							collider.play_sound()
							collider.update_text()
					if collider is WandStation:
						collider.combine_items()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forwards", "backwards")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
