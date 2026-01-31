extends Node2D

func _ready() -> void:
	pass 
#
func _process(delta: float) -> void:
	pass

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	DialogueManager.show_example_dialogue_balloon(load ("res://dialogue.dialogue"), "origami")
	get_parent().object_interacted("origami")
