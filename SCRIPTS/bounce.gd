extends Area2D

@onready var bouncesound = $AudioStreamPlayer2D
@export var bounce_force :float = -1100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	if bouncesound.playing and bouncesound.get_playback_position() >= 0.75:
		bouncesound.stop()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.velocity.y = bounce_force
		bouncesound.play(0.3)
		
