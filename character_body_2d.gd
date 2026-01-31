extends CharacterBody2D 
var direction : Vector2 = Vector2.ZERO
var speed : float = 200.0
@onready var animation_tree = $AnimationTree
@onready var state_machine = animation_tree.get("parameters/playback")

var flag = 0

func _physics_process(_delta):
	if Input.is_action_just_pressed("ui_accept"):
		DialogueManager.show_example_dialogue_balloon(load ("res://dialogue.dialogue"), "start")
		return
	
	direction = Input.get_vector("left","right","up","down")
	
	velocity = direction * speed
	move_and_slide()
	
	# Switch animation state
	if direction != Vector2.ZERO:
		state_machine.travel("walk")
		update_blend_position()
	else:
		state_machine.travel("stand")

func update_blend_position():
	animation_tree["parameters/walk/blend_position"] = direction
