extends Area2D

@export var bounce_force :float = -1300

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.velocity.y = bounce_force
