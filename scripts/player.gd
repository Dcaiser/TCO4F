extends CharacterBody2D

# Movement settings
@export var move_speed: float = 120.0
@export var jump_velocity: float = -300.0
@export var gravity: float = 980.0

# References
@onready var visual: Polygon2D = $Polygon2D
@onready var interaction_area: Area2D = $InteractionArea
@onready var prompt: Label = $Prompt

# Interaction
var nearby_interactable: Area2D = null


func _ready() -> void:
	# Placeholder visual
	visual.polygon = PackedVector2Array([
		Vector2(-6, -12),
		Vector2(6, -12),
		Vector2(6, 12),
		Vector2(-6, 12)
	])

	visual.color = Color(0.45, 0.65, 0.85)

	# Connect interaction signals
	interaction_area.area_entered.connect(_on_area_entered)
	interaction_area.area_exited.connect(_on_area_exited)


func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Horizontal movement
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * move_speed

	# Interaction input
	if Input.is_action_just_pressed("interact"):
		try_interact()

	# Move character
	move_and_slide()


func _on_area_entered(area: Area2D) -> void:
	if area.has_method("interact"):
		nearby_interactable = area
		area.show_prompt()


func _on_area_exited(area: Area2D) -> void:
	if area == nearby_interactable:
		area.hide_prompt()
		nearby_interactable = null


func try_interact() -> void:
	if nearby_interactable != null:
		nearby_interactable.interact()
