extends Area2D

@export var speed := 120.0
@export var float_speed := 40.0
@export var float_delay := 0.25
@export var lifetime := 2.0
@export var trapped_lifetime := 3.0

var dir := 1
var timer := 0.0
var float_up := false

var trapped_enemy = null
var trapped_timer := 0.0


func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))


func _physics_process(delta):
	timer += delta

	# If carrying an enemy → float upward and move enemy
	if trapped_enemy:
		trapped_timer += delta

		position.y -= float_speed * delta
		trapped_enemy.global_position = global_position

		# Bubble pops automatically after trapped_lifetime
		if trapped_timer >= trapped_lifetime:
			release_enemy()
			queue_free()
		return

	# Only pop if NOT trapping an enemy
	if trapped_enemy == null and timer >= lifetime:
		pop_bubble()
		return

	# Normal bubble movement before trapping
	if timer < float_delay:
		position.x += speed * dir * delta
	else:
		float_up = true

	if float_up:
		position.y -= float_speed * delta


func _on_body_entered(body):
	# Already carrying someone
	if trapped_enemy != null:
		if body.is_in_group("player"):
			pop_bubble()
		return

	# Trap enemy
	if body.is_in_group("enemy"):
		trapped_enemy = body
		body.trap()
		timer = 0.0
		trapped_timer = 0.0
		return


func pop_bubble():
	if trapped_enemy:
		# ADD SCORE THROUGH HUD (NOT GameManager)
		var hud = get_tree().get_first_node_in_group("hud")
		if hud:
			hud.add_score(100)

		trapped_enemy.queue_free()

	queue_free()


func release_enemy():
	if trapped_enemy:
		trapped_enemy.reset_to_spawn()
		trapped_enemy = null
