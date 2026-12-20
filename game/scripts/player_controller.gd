extends CharacterBody3D
class_name GIPlayerController

@export var move_speed: float = 5.0
@export var acceleration: float = 18.0
@export var jump_velocity: float = 5.2
@export var camera_sensitivity: float = 0.006

var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
var touch_direction: Vector2 = Vector2.ZERO
var jump_requested: bool = false
var camera_yaw: float = 0.0
var camera_pitch: float = -0.22
@onready var spring_arm: SpringArm3D = $SpringArm3D

func _ready() -> void:
    _setup_input_actions()
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
    _apply_camera_rotation()

func _setup_input_actions() -> void:
    var bindings := {
        "move_left": [KEY_A, KEY_LEFT],
        "move_right": [KEY_D, KEY_RIGHT],
        "move_forward": [KEY_W, KEY_UP],
        "move_back": [KEY_S, KEY_DOWN],
        "jump": [KEY_SPACE]
    }
    for action_name in bindings:
        if not InputMap.has_action(action_name):
            InputMap.add_action(action_name)
        for keycode in bindings[action_name]:
            var event := InputEventKey.new()
            event.physical_keycode = keycode
            if not InputMap.action_has_event(action_name, event):
                InputMap.action_add_event(action_name, event)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
        camera_yaw -= event.relative.x * camera_sensitivity
        camera_pitch = clampf(camera_pitch - event.relative.y * camera_sensitivity, -0.85, 0.25)
        _apply_camera_rotation()
    elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta
    var keyboard := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var direction_2d := (keyboard + touch_direction).limit_length(1.0)
    var basis := Basis(Vector3.UP, camera_yaw)
    var move_direction := basis * Vector3(direction_2d.x, 0.0, direction_2d.y)
    var target := move_direction * move_speed
    velocity.x = move_toward(velocity.x, target.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target.z, acceleration * delta)
    if (Input.is_action_just_pressed("jump") or jump_requested) and is_on_floor():
        velocity.y = jump_velocity
    jump_requested = false
    if move_direction.length_squared() > 0.001:
        rotation.y = lerp_angle(rotation.y, atan2(-move_direction.x, -move_direction.z), 10.0 * delta)
    move_and_slide()

func set_touch_direction(value: Vector2) -> void:
    touch_direction = value.limit_length(1.0)

func request_jump() -> void:
    jump_requested = true

func _apply_camera_rotation() -> void:
    spring_arm.rotation = Vector3(camera_pitch, camera_yaw, 0.0)
