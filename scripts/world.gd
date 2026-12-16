extends Node3D

func _ready():
    create_world()

func create_world():
    var ground = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(100, 1, 100)
    ground.mesh = mesh
    ground.position.y = -0.5

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.25, 0.55, 0.25)
    ground.material_override = material
    add_child(ground)

    var sun = DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-45, -30, 0)
    add_child(sun)

    var camera = Camera3D.new()
    camera.position = Vector3(0, 8, 12)
    camera.rotation_degrees = Vector3(-25, 0, 0)
    add_child(camera)

    print("Romance World 3D is ready!")
