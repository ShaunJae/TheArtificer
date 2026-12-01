extends Node3D

@onready var anchor : StaticBody3D = $Anchor

@onready var joint_anchor : PinJoint3D = $JointAnchor
@onready var rope_upper : Node3D = $RopeUpper
@onready var joint_middle : PinJoint3D = $JointMiddle
@onready var rope_lower : Node3D = $RopeLower
@onready var joint_lamp : PinJoint3D = $JointLamp

@onready var lamp : RigidBody3D = $Lamp

func _ready() -> void:
	#joint_anchor.node_a = anchor
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
