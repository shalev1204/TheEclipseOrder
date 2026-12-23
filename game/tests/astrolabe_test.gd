extends Node3D
## Method test, not part of the game design: turns the astrolabe's moving parts.
## Drag to look around it, use the wheel to come closer.

const ORBIT_SPEED := 0.006
const EASE := 6.0

var _yaw := -0.15
var _pitch := 0.03
var _distance := 0.62
var _time := 0.0

@onready var _pivot: Node3D = $Pivot
@onready var _camera: Camera3D = $Pivot/Camera
@onready var _vertical: Node3D = $Astrolabe.find_child("RingVertical")
@onready var _horizontal: Node3D = $Astrolabe.find_child("RingHorizontal")
@onready var _alidade: Node3D = $Astrolabe.find_child("Alidade")
@onready var _bob: Node3D = $Astrolabe.find_child("PlumbBob")


func _ready() -> void:
	get_viewport().msaa_3d = Viewport.MSAA_4X


func _process(delta: float) -> void:
	_time += delta
	_vertical.rotation.y = deg_to_rad(65.0 + 22.0 * sin(_time * 0.35))
	_horizontal.rotation.x = deg_to_rad(52.0 + 14.0 * sin(_time * 0.27 + 1.0))
	_alidade.rotation.z = deg_to_rad(21.0 + 16.0 * sin(_time * 0.22))
	_bob.rotation.z = deg_to_rad(2.5 * sin(_time * 1.6))
	var weight := 1.0 - exp(-EASE * delta)
	_pivot.rotation.y = lerp_angle(_pivot.rotation.y, _yaw, weight)
	_pivot.rotation.x = lerp_angle(_pivot.rotation.x, _pitch, weight)
	_camera.position.z = lerpf(_camera.position.z, _distance, weight)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and event.button_mask & MOUSE_BUTTON_MASK_LEFT:
		_yaw -= event.relative.x * ORBIT_SPEED
		_pitch = clampf(_pitch - event.relative.y * ORBIT_SPEED, -1.2, 1.2)
	elif event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_distance = maxf(_distance * 0.9, 0.25)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_distance = minf(_distance * 1.1, 1.2)
