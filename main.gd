extends Node2D

@onready var notif = $Label

var interacted_objects = {
	"origami": false,
	"sketch": false,
	"diary": false
}

var interactions_count = 0
var required_interactions = 3

var thanks = 0

func _ready() -> void:
	DialogueManager.show_example_dialogue_balloon(load ("res://dialogue.dialogue"), "start")
	await DialogueManager.dialogue_ended
	DialogueManager.show_example_dialogue_balloon(load ("res://dialogue.dialogue"), "opening")


func object_interacted(object_name: String):
	if not interacted_objects[object_name]:
		interacted_objects[object_name] = true
		interactions_count += 1
		
		
		print("Interacted with: ", object_name)
		print("Total interactions: ", interactions_count)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	
	if interactions_count > 2:
		if thanks < 1:
			thanks +=1
			DialogueManager.show_example_dialogue_balloon(load ("res://dialogue.dialogue"), "ending")
			await DialogueManager.dialogue_ended
			get_tree().quit()
		
	


func _on_bed_body_entered(body: CharacterBody2D) -> void:
	if thanks < 1:
		DialogueManager.show_example_dialogue_balloon(load ("res://dialogue.dialogue"), "bed")
	

func _on_door_body_entered(body: CharacterBody2D) -> void:
	DialogueManager.show_example_dialogue_balloon(load ("res://dialogue.dialogue"), "door")
