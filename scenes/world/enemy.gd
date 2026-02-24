extends CharacterBody2D
class_name Enemy

# Enemy States
enum State { ACTIVE, TRAPPED }
var state = State.ACTIVE

@export var speed := 30.0
@export var flip_interval := 1.0

var direction := -1
var timer := 0.0
var spawn_position: Vector2

const GRAVITY := 900.0


func _ready():
	spawn_position = global_position


func _physics_process(delta):
	if state == State.ACTIVE:
		_active_movement(delta)
	elif state == State.TRAPPED:
		velocity = Vector2.ZERO
		move_and_slide()


func _active_movement(delta):
	velocity.x = direction * speed
	velocity.y += GRAVITY * delta

	move_and_slide()

	timer += delta
	if timer >= flip_interval:
		timer = 0.0
		direction *= -1
		flip_sprite()


func flip_sprite():
	if $Sprite2D:
		$Sprite2D.flip_h = direction > 0


# -------------------------
# TRAP ENEMY (bubble hit)
# -------------------------
func trap():
	state = State.TRAPPED
	velocity = Vector2.ZERO

	if $CollisionShape2D:
		$CollisionShape2D.disabled = true

	set_physics_process(true)


# -------------------------
# POP ENEMY (player pops bubble)
# -------------------------
func pop():
	# Add score
	var hud = get_tree().get_first_node_in_group("hud")
	if hud:
		hud.add_score(100)

	# Remove enemy
	queue_free()


# -------------------------
# RESET ENEMY (bubble expires)
# -------------------------
func reset_to_spawn():
	state = State.ACTIVE
	velocity = Vector2.ZERO
	global_position = spawn_position

	if $CollisionShape2D:
		$CollisionShape2D.disabled = false
