extends CanvasLayer

var player: Node
var held: Dictionary = {}

func _ready() -> void:
    var layer := Control.new()
    layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    layer.mouse_filter = Control.MOUSE_FILTER_PASS
    add_child(layer)
    _add_move_button(layer, "↑", "forward", Vector2(84, -190), Vector2(0, -1))
    _add_move_button(layer, "←", "left", Vector2(24, -130), Vector2(-1, 0))
    _add_move_button(layer, "→", "right", Vector2(144, -130), Vector2(1, 0))
    _add_move_button(layer, "↓", "back", Vector2(84, -70), Vector2(0, 1))
    var jump := Button.new()
    jump.text = "JUMP"
    jump.custom_minimum_size = Vector2(82, 64)
    jump.anchor_left = 1.0
    jump.anchor_top = 1.0
    jump.anchor_right = 1.0
    jump.anchor_bottom = 1.0
    jump.offset_left = -112
    jump.offset_top = -112
    jump.offset_right = -24
    jump.offset_bottom = -40
    layer.add_child(jump)
    jump.pressed.connect(_jump)

func _add_move_button(parent: Control, caption: String, key: String, offset: Vector2, direction: Vector2) -> void:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(56, 56)
    button.anchor_left = 0.0
    button.anchor_top = 1.0
    button.anchor_right = 0.0
    button.anchor_bottom = 1.0
    button.offset_left = offset.x
    button.offset_top = offset.y
    button.offset_right = offset.x + 56
    button.offset_bottom = offset.y + 56
    parent.add_child(button)
    button.button_down.connect(_press.bind(key, direction))
    button.button_up.connect(_release.bind(key))

func _press(key: String, direction: Vector2) -> void:
    held[key] = direction
    _refresh_direction()

func _release(key: String) -> void:
    held.erase(key)
    _refresh_direction()

func _refresh_direction() -> void:
    var combined := Vector2.ZERO
    for direction in held.values():
        combined += direction
    if is_instance_valid(player):
        player.call("set_touch_direction", combined.limit_length(1.0))

func _jump() -> void:
    if is_instance_valid(player):
        player.call("request_jump")
