extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const HUD_SCRIPT = preload("res://scripts/mobile_hud.gd")

func _ready() -> void:
    _create_environment()
    _create_ground()
    _create_landmarks()
    var player := PLAYER_SCENE.instantiate()
    player.position = Vector3(0, 1.1, 5)
    add_child(player)
    var hud := CanvasLayer.new()
    hud.name = "MobileHUD"
    hud.set_script(HUD_SCRIPT)
    hud.set("player", player)
    add_child(hud)
    _create_welcome_marker()

func _create_environment() -> void:
    var environment := Environment.new()
    environment.background_mode = Environment.BG_SKY
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color(0.68, 0.76, 0.82)
    environment.ambient_light_energy = 0.7
    var world := WorldEnvironment.new()
    world.environment = environment
    add_child(world)
    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -25, 0)
    sun.light_energy = 1.15
    sun.shadow_enabled = true
    add_child(sun)

func _create_ground() -> void:
    var ground := StaticBody3D.new()
    ground.name = "GreenValleyGround"
    var mesh_instance := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(180, 180)
    mesh_instance.mesh = plane
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.22, 0.38, 0.20)
    material.roughness = 1.0
    plane.material = material
    ground.add_child(mesh_instance)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(180, 0.5, 180)
    collision.shape = shape
    collision.position.y = -0.25
    ground.add_child(collision)
    add_child(ground)

func _create_landmarks() -> void:
    _add_tree(Vector3(-8, 0, -8), 1.0)
    _add_tree(Vector3(-12, 0, -3), 1.25)
    _add_tree(Vector3(10, 0, -10), 1.1)
    _add_tree(Vector3(14, 0, 2), 0.9)
    _add_house(Vector3(7, 0, 8))

func _add_tree(at: Vector3, scale_factor: float) -> void:
    var tree := Node3D.new()
    tree.position = at
    tree.scale = Vector3.ONE * scale_factor
    var trunk := MeshInstance3D.new()
    var trunk_mesh := CylinderMesh.new()
    trunk_mesh.top_radius = 0.18
    trunk_mesh.bottom_radius = 0.25
    trunk_mesh.height = 2.0
    trunk.mesh = trunk_mesh
    var bark := StandardMaterial3D.new()
    bark.albedo_color = Color(0.28, 0.17, 0.09)
    trunk.material_override = bark
    trunk.position.y = 1.0
    tree.add_child(trunk)
    var crown := MeshInstance3D.new()
    var crown_mesh := SphereMesh.new()
    crown_mesh.radius = 1.25
    crown_mesh.height = 2.3
    crown.mesh = crown_mesh
    var leaves := StandardMaterial3D.new()
    leaves.albedo_color = Color(0.12, 0.30, 0.13)
    crown.material_override = leaves
    crown.position.y = 2.5
    tree.add_child(crown)
    add_child(tree)

func _add_house(at: Vector3) -> void:
    var house := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = Vector3(4.0, 2.6, 3.5)
    house.mesh = mesh
    house.position = at + Vector3(0, 1.3, 0)
    var wall := StandardMaterial3D.new()
    wall.albedo_color = Color(0.62, 0.48, 0.31)
    house.material_override = wall
    add_child(house)

func _create_welcome_marker() -> void:
    var marker := Label3D.new()
    marker.text = "GREEN VALLEY  |  START"
    marker.position = Vector3(0, 3.0, -4)
    marker.font_size = 48
    marker.modulate = Color(1.0, 0.82, 0.42)
    add_child(marker)
