extends CharacterBody2D

@export var move_speed: float = 200.0
@export var jump_velocity: float = -400.0
@export var gravity: float = 900.0

@export var bubble_scene: PackedScene   

var facing := 1   # 1 = right, -1 = left

var lives := 3
var invincible := false
var invincible_time := 1.0
var invincible_timer := 0.0

var start_position := Vector2.ZERO

func _ready():
	start_position = global_position


func _physics_process(delta: float) -> void:
	# Invincibility timer
	if invincible:
		invincible_timer += delta
		if invincible_timer >= invincible_time:
			invincible = false

	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Horizontal movement
	var input_dir := Input.get_axis("move_left", "move_right")
	velocity.x = input_dir * move_speed

	# Update facing direction
	if input_dir != 0:
		facing = sign(input_dir)

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Fire bubble
	if Input.is_action_just_pressed("fire"):
		shoot_bubble()

	move_and_slide()


func shoot_bubble():
	if bubble_scene == null:
		print("Bubble scene not assigned!")
		return

	var b = bubble_scene.instantiate()
	var offset := Vector2(12 * facing, -4)
	b.position = global_position + offset
	b.dir = facing
	get_parent().add_child(b)


func _on_hitbox_body_entered(body):
	if body.is_in_group("enemy"):
		take_damage()
		reset_to_start()


func _on_water_body_entered(body):
	if body == self:
		take_damage()
		reset_to_start()


func take_damage():
	if invincible:
		return

	lives -= 1
	invincible = true
	invincible_timer = 0.0

	print("Player hit! Lives left:", lives)

	if lives <= 0:
		game_over()


func game_over():
	var hud = get_tree().get_first_node_in_group("hud")
	if hud:
		hud.show_game_over()


func reset_to_start():
	global_position = start_position
	velocity = Vector2.ZERO
