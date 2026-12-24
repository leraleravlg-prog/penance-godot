extends CharacterBody2D

const SPEED := 92.0
const JUMP := -215.0
const GRAV := 640.0
const COYOTE := 0.09

var invuln := 0.0
var atk := 0.0
var coyote := 0.0
var facing := 1.0
var hitbox: Area2D
var body: Polygon2D

func _ready() -> void:
	collision_layer = 1
	collision_mask = 2
	var cap := CapsuleShape2D.new()
	cap.radius = 5.0
	cap.height = 20.0
	var cs := CollisionShape2D.new()
	cs.shape = cap
	add_child(cs)
	body = Polygon2D.new()
	body.polygon = PackedVector2Array([Vector2(-5, -10), Vector2(5, -10), Vector2(5, 10), Vector2(-5, 10)])
	body.color = Color(0.80, 0.76, 0.66)
	add_child(body)
	var rs := RectangleShape2D.new()
	rs.size = Vector2(24, 16)
	var hs := CollisionShape2D.new()
	hs.shape = rs
	hitbox = Area2D.new()
	hitbox.add_child(hs)
	hitbox.position = Vector2(15, 0)
	hitbox.monitoring = false
	add_child(hitbox)
	hitbox.body_entered.connect(_on_hit)

func _physics_process(dt: float) -> void:
	invuln = maxf(invuln - dt, 0.0)
	atk = maxf(atk - dt, 0.0)
	coyote = maxf(coyote - dt, 0.0) if not is_on_floor() else COYOTE

	if atk <= 0.0:
		velocity.x = move_toward(velocity.x, Touch.axis * SPEED, 900.0 * dt)
		if absf(Touch.axis) > 0.1:
			facing = signf(Touch.axis)
	if not is_on_floor():
		velocity.y = minf(velocity.y + GRAV * dt, 420.0)
	if Touch.jump_just and coyote > 0.0:
		velocity.y = JUMP
		coyote = 0.0
	if Touch.jump_held and velocity.y < -60.0:
		velocity.y += 420.0 * dt
	if Touch.attack_just and atk <= 0.0:
		_swing()
	move_and_slide()

func _swing() -> void:
	atk = 0.26
	hitbox.position = Vector2(15 * facing, 0)
	hitbox.monitoring = true
	body.color = Color(0.95, 0.88, 0.70)
	await get_tree().create_timer(0.12).timeout
	hitbox.monitoring = false
	body.color = Color(0.80, 0.76, 0.66)

func _on_hit(other: Node) -> void:
	if other.has_method("take_hit"):
		other.take_hit(1, facing)

func hurt(n: int, from: float) -> void:
	if invuln > 0.0:
		return
	invuln = 0.7
	GameState.hurt(n)
	velocity.x = -from * 140.0
	velocity.y = -90.0
