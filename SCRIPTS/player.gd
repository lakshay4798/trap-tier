extends CharacterBody2D

@onready var door = $"../door"
@onready var door16 = $"../door"
@onready var animated : AnimatedSprite2D = $AnimatedSprite2D
#@onready var timer = $"../AudioStreamPlayer2D"
#@onready var color : ColorRect = $CanvasLayer/ColorRect
@onready var player = $"."
@onready var click = $AudioStreamPlayer2D
@onready var deathhh = $AudioStreamPlayer2D
@export var SPEED : float = 300.0
@export var JUMP_VELOCITY : float = -400.0
@export var move_left_action: String = "move_left"
@export var move_right_action: String = "move_right"
#@onready var info :Panel = $infowindow

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var is_dead: bool = false
var label_timer = 8.0

#LEVEL8
var timer: AudioStreamPlayer2D = null
var Label8level: Label = null
var level8door: Node2D = null
var level8door2: Node2D = null
var level8label: Label = null

#level11
#var level11fake :TileMapLayer = null


func _ready() -> void:
	# #LEVEL8
	if get_tree().current_scene.name.to_lower() == "level_8":
		level8label = get_node_or_null("../Label") as Label
		level8door = get_node_or_null("../door") as Node2D
		level8door2 = get_node_or_null("../door2") as Node2D
		Label8level = get_node_or_null("../Label2") as Label
		timer = get_node_or_null("../AudioStreamPlayer2D") as AudioStreamPlayer2D
		
		if level8door2:
			level8door2.visible = false
		if level8label:
			level8label.visible = false
		if Label8level:
			Label8level.visible = false
		await get_tree().create_timer(5.0).timeout
		if is_instance_valid(level8label):
			level8label.visible = true
			
	if "level_30" in get_tree().current_scene.name.to_lower():
		await get_tree().create_timer(5.0).timeout
		$"../Label2".show()
		
	#if "level_10" in get_tree().current_scene.name.to_lower():
		#gravity = 10000.0

func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_R):
		#get_tree().reload_current_scene()
		await get_tree().create_timer(0.3).timeout
		get_tree().change_scene_to_file("res://TSCN/start.tscn")
	elif Input.is_key_pressed(KEY_F):
		await get_tree().create_timer(0.15).timeout
		get_tree().reload_current_scene()
	#elif Input.is_key_pressed(KEY_C):
		#info.visible = true


func _physics_process(delta: float) -> void:
	if velocity.x> 1 or velocity.x <-1:
		animated.animation = "run"
	#if is_dead:
		#return
	else:
		animated.animation = "idle"
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	#restart levels
	#if Input.is_key_pressed(KEY_R):
		#get_tree().reload_current_scene()

	if "level_4" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_S) or Input.is_action_pressed("ui_down"):
			scale = Vector2(0.5, 0.4)
		else:
			scale = Vector2(1.0, 0.9)

	if "level_5" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_SPACE):
			velocity.y = JUMP_VELOCITY * 0
			door.global_position = Vector2(190,270)

	if "level_8" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_S) or Input.is_action_pressed("ui_down"):
			scale = Vector2(0.1, 0.1)
		else:
			scale = Vector2(4.0, 0.5)
		if Input.is_key_pressed(KEY_ENTER):
			velocity.y = JUMP_VELOCITY * 0
			if level8door:
				level8door.global_position = Vector2(-3000, 200)
			if level8label:
				level8label.visible = true
			set_physics_process(false)
			timer.play()
			await get_tree().create_timer(3.0).timeout
			if Label8level:
				Label8level.visible = true
			if level8door2:
				level8door2.visible = true
			await get_tree().create_timer(7.0).timeout
			set_physics_process(true)

	if "level_9" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_SPACE) and Input.is_action_just_pressed("ui_accept"):
			if get_tree().current_scene.name.to_lower() == "level_9":
				velocity.y = -100.0  # Flap/jump in mid-air
			#elif is_on_floor():
				#velocity.y = -900.0  # Standard floor jump

	if "level_10" in get_tree().current_scene.name.to_lower():
		#if Input.is_key_pressed(KEY_SPACE):
			#velocity.y = -50.0
		if Input.is_key_pressed(KEY_T):
			velocity.y = -900.0

	if "level_11" in get_tree().current_scene.name.to_lower():
		if Input.is_action_just_pressed("ui_accept"):
			var temp = move_left_action
			move_left_action = move_right_action
			move_right_action = temp
			await get_tree().create_timer(20.0).timeout
			$"../TileMapLayer2".visible = true
		#await get_tree().create_timer(10.0).timeout
		#door.global_position = Vector2(200,200)

	if "level_12" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_SPACE) and Input.is_action_just_pressed("ui_accept"):
			if get_tree().current_scene.name.to_lower() == "level_12":
				velocity.y = -100.0

	if "level_13" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_SPACE):
			#player.visible = false
			velocity.y = +1000

	if "level_14" in get_tree().current_scene.name.to_lower():
		#velocity.y = -10
		#if Input.is_key_pressed(KEY_SPACE):
			#velocity.y = +
		if Input.is_key_pressed(KEY_V):
			player.visible = true
		if label_timer> 0:
			$"../Label".visible = false
			label_timer -= delta
		else:
			$"../Label".visible = true 

	if "level_16" in get_tree().current_scene.name.to_lower():
		velocity.x = 0
		animated.animation = "idle"
		if Input.is_key_pressed(KEY_SPACE):
			animated.animation = "die"
		#animated.flip_h = true
		var direction = Input.get_axis("ui_left","ui_right")
		if direction and door16:
			door16.position.x += direction * 300 * delta
	else:
		var direction = Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction *SPEED
		else:
			velocity.x = move_toward(velocity.x ,0,SPEED)

	if "level_18" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_SPACE):
			velocity.y = -700.0
		if Input.is_key_pressed(KEY_L):
			#$"../ColorRect".color = whit
			pass

	if "level_19" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_W):
		#if Input.is_key_pressed(KEY_SPACE) and Input.is_key_pressed(KEY_W):
			#with and in between two different input it means u have to press both to perform function
			$death.play()
			$deathparticles.emitting = true
			$AnimatedSprite2D.visible = false
			$CollisionShape2D.set_deferred("disabled", true)
			set_physics_process(false)
			
			await get_tree().create_timer(1.5).timeout
			$"../Label".visible = true
			
	if "level_20" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_L):
			scale = Vector2(9,0.6)
		elif Input.is_key_pressed(KEY_S):
			scale = Vector2(0.2,0.2)
		else:
			scale = Vector2(0.6,0.6)
			
	if "level_22" in get_tree().current_scene.name.to_lower():
		pass
		
	if "level_25" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_ENTER):
			$"../spikes".visible = true
			$"../spikes2".visible = true
			$"../spikes3".visible = true
			$"../spikes4".visible = true
		#pass
	if "level_27" in get_tree().current_scene.name.to_lower():
		pass
		#$"../realdoor".visible = true
		
	if "level_28" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_S):
			scale = Vector2(0.1,0.1)
		#else:
			#scale = Vector2(0.5,0.5)
		if Input.is_key_pressed(KEY_B):
			$death.play()
			$deathparticles.emitting = true
			$AnimatedSprite2D.visible = false
			$CollisionShape2D.set_deferred("disabled", true)
			set_physics_process(false)
			
			await get_tree().create_timer(1).timeout
			$"../Label4".show()


	if "level_29" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_SPACE):
			velocity.y = -400
		#await get_tree().create_timer(3).timeout
		#velocity.y = 100
	
	if "level_30" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_L):
			#$"../door2".wrong_door = false
			$"../TileMapLayer2".clear()

	if "endscene" in get_tree().current_scene.name.to_lower():
		#set_physics_process(false)
		if Input.is_key_pressed(KEY_ENTER):
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file("res://TSCN/level_1.tscn")
		else:
			return


	var direction := Input.get_axis(move_left_action, move_right_action)
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)


	if direction == 1.0:
		animated.flip_h = false
	elif direction == -1.0:
		animated.flip_h = true
		


	if not "level_16" in get_tree().current_scene.name.to_lower():
		if is_inside_tree():
			move_and_slide()
#
#func _doormove():
	#player.scale = Vector2(4,1)

func _on_area_2d_body_entered(_body: Node2D) -> void:
	player.visible  = false
	#await get_tree().create_timer(1.5).timeout
	#player.visible = true
	#await get_tree().create_timer(1.5).timeout
	#player.visible = false


func _on_button_pressed() -> void:
	click.play()
	await get_tree().create_timer(0.3).timeout
	get_tree().change_scene_to_file("res://TSCN/start.tscn")



	
