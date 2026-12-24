extends Node2D

const PlayerScript := preload("res://scripts/player.gd")
const RoomScript := preload("res://scripts/room.gd")
const HudScript := preload("res://scripts/hud.gd")
const TouchScript := preload("res://scripts/touch_ui.gd")

var player: CharacterBody2D
var room: Node2D
var cam: Camera2D
var hud: CanvasLayer
var ui: CanvasLayer

func _ready() -> void:
	RenderingServer.set_default_clear_color(Color(0.05, 0.05, 0.07))
	GameState.reset()
	player = PlayerScript.new()
	player.position = Vector2(40, 120)
	add_child(player)
	cam = Camera2D.new()
	cam.limit_left = 0
	cam.limit_top = 0
	cam.limit_right = 320
	cam.limit_bottom = 192
	cam.position_smoothing_enabled = true
	cam.position_smoothing_speed = 6.0
	player.add_child(cam)
	cam.make_current()
	hud = HudScript.new()
	add_child(hud)
	ui = TouchScript.new()
	add_child(ui)
	RoomManager.room_changed.connect(_on_room)
	_open(0, false)

func _open(i: int, from_left: bool) -> void:
	if room != null:
		room.queue_free()
	room = RoomScript.new()
	room.index = i
	add_child(room)
	room.door_left.connect(func(): _open(maxi(i - 1, 0), true))
	room.door_right.connect(func(): _open(mini(i + 1, 2), false))
	player.position = Vector2(40 if from_left else 280, 150)
	player.velocity = Vector2.ZERO
	hud.refresh(GameState.hp, GameState.essence)

func _on_room(i: int, from_left: bool) -> void:
	_open(i, from_left)

func _process(_d: float) -> void:
	hud.refresh(GameState.hp, GameState.essence)
