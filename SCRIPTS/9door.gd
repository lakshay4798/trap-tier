extends Area2D
@onready var realdoor = $"../realdoor"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	realdoor.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$"../Label2".visible = true
		
		await get_tree().create_timer(5.0).timeout
		realdoor.position = Vector2(-938,74)
		realdoor.visible = true
		await get_tree().create_timer(3.0).timeout
		$"../spikes".position = Vector2(-150,173)
		$"../spikes".visible  = true
