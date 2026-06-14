extends CharacterBody3D
#-----------------------------
@onready var head: Node3D = $head
@onready var camera_3d: Camera3D = $head/Camera3D
@onready var ap: AnimationPlayer = $AnimationPlayer
@onready var fule: CPUParticles3D = $CPUParticles3D
@onready var camera : Camera3D = $head/Camera3D
@onready var label: Label = $"../Node2D/CanvasLayer/Label"
#-----------------------------
var SPEED = 25
var player_move = false
var car_color = "yellow"
var slow = false
var JUMP_VELOCITY = 50
var حساسيه  = 0.003
var fast = "normal"
var pon = "no"
var gravity = 60
var jump = "no"
var jump2 = 100
var mouse_mode = 1
var mouse = true
var coin = 0
var chang_color = false
var get_camera_again = false
var dash = 500
#------------------------------
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	pass
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and mouse == true:
		rotate_y(-event.relative.x * حساسيه)
		head.rotate_x(-event.relative.y * حساسيه)
		head.rotation.x = clamp( head.rotation.x , PI/-2 , PI/2 )

func _physics_process(delta: float) -> void:
	if car_color == "yellow" and chang_color == true:
		ap.play("yellow")
		chang_color = false
		pass
	elif car_color == "smok" and chang_color == true:
		ap.play("smok")
		chang_color = false
	elif car_color == "smok2" and chang_color == true:
		ap.play("smok2")
		chang_color = false
		
	label.text =  "coin = "+str(coin)
	
	
	if Input.is_action_just_pressed("esc") and mouse_mode == 1:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		mouse_mode = 2
		mouse = true
	elif Input.is_action_just_pressed("esc") and mouse_mode == 2:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		mouse_mode = 1
		mouse = false
		pass
	
	if jump == "jump!!!":
		velocity.y = jump2
		jump = "no"
		pass
	if Input.is_action_pressed("q") and slow == false and fast == "normal1" and player_move == true :
		if pon == "yes":
			fast = "normal"
			ap.play("fast")
			pon = "no"
		SPEED = 100
		fast = "normal"
		get_camera_again = true
	elif not Input.is_action_pressed("q") and fast == "normal":
		if pon != "yes":
			ap.play("no fast")
			await ap.animation_finished
		SPEED = 15
		fast = "normal1"
		pon = "yes"
		get_camera_again = false
	elif player_move == false:
		if get_camera_again == true:
			ap.play("no fast")
			get_camera_again = false
		pon = "yes"
		SPEED = 15
	if not is_on_floor():
		velocity.y += -gravity * delta
	if Input.is_action_just_pressed(" spsce") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		player_move = true
		fule.emitting = true
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		player_move = false
		if fast == "normal1":
			ap.play("stand")
		fule.emitting = false
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
