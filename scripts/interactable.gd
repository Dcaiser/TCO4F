extends Area2D

@export var interaction_text: String = "Interact"

@onready var prompt: Label = $Prompt


func _ready() -> void:
	prompt.text = "E - " + interaction_text
	prompt.hide()


func show_prompt() -> void:
	prompt.show()


func hide_prompt() -> void:
	prompt.hide()


func interact() -> void:
	print("Interacting with: ", interaction_text)
