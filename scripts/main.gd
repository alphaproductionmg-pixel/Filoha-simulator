extends Node3D

var treasury: float = 1000.0
var population: int = 100
var farms: int = 0
var elapsed: float = 0.0
var hud: Label
var world: Node3D
var build_button: Button
var status_label: Label
var paused: bool = false
var autosave_elapsed: float = 0.0
const SAVE_PATH := "user://save.cfg"
const SAVE_VERSION := 1

func _ready() -> void:
    load_game()
    build_world()
    for i in range(farms):
        draw_farm(i)
    build_ui()
    refresh()

func _process(delta: float) -> void:
    if paused:
        return
    elapsed += delta
    if elapsed >= 1.0:
        var seconds: int = int(elapsed)
        elapsed -= seconds
        treasury += seconds * (2 + farms * 3)
        refresh()
        autosave_elapsed += seconds
        if autosave_elapsed >= 10.0:
            autosave_elapsed = 0.0
            save_game()

func box_at(pos: Vector3, size: Vector3, color: Color) -> void:
    var mesh := MeshInstance3D.new()
    var shape := BoxMesh.new()
    shape.size = size
    var mat := StandardMaterial3D.new()
    mat.albedo_color = color
    shape.material = mat
    mesh.mesh = shape
    mesh.position = pos
    world.add_child(mesh)

func build_world() -> void:
    world = Node3D.new()
    add_child(world)
    box_at(Vector3(0,-0.25,0), Vector3(12,0.5,12), Color("#6e9c59"))
    box_at(Vector3(0,0.01,0), Vector3(12,0.03,1), Color("#c2a478"))
    box_at(Vector3(0,0.01,0), Vector3(1,0.03,12), Color("#c2a478"))
    box_at(Vector3(-2,0.65,-2), Vector3(2,1.3,2), Color("#e7cf9e"))
    box_at(Vector3(-2,1.4,-2), Vector3(2.3,0.3,2.3), Color("#a64f39"))
    box_at(Vector3(2,0.4,-2), Vector3(1.5,0.8,1.5), Color("#d4a35d"))
    for i in range(12):
        var x := -5.0 + float(i % 4) * 0.65
        var z := 2.0 + float(i / 4) * 0.8
        box_at(Vector3(x,0.35,z), Vector3(0.35,0.7,0.35), Color("#3f7549"))
    var camera := Camera3D.new()
    add_child(camera)
    camera.position = Vector3(15,18,15)
    camera.look_at(Vector3.ZERO)
    camera.projection = Camera3D.PROJECTION_ORTHOGONAL
    camera.size = 21
    var light := DirectionalLight3D.new()
    add_child(light)
    light.rotation_degrees = Vector3(-55,-35,0)
    light.light_energy = 1.2
    light.shadow_enabled = true

func build_ui() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)
    var panel := ColorRect.new()
    panel.color = Color("#142638")
    panel.position = Vector2(0,0)
    panel.size = Vector2(720,210)
    layer.add_child(panel)
    var title := Label.new()
    title.text = "FILOHA  /  SIMULATOR"
    title.position = Vector2(28,22)
    title.add_theme_font_size_override("font_size", 32)
    layer.add_child(title)
    hud = Label.new()
    hud.position = Vector2(28,78)
    hud.add_theme_font_size_override("font_size", 25)
    layer.add_child(hud)
    var bottom := ColorRect.new()
    bottom.color = Color("#142638")
    bottom.position = Vector2(0,1010)
    bottom.size = Vector2(720,270)
    layer.add_child(bottom)
    var button := Button.new()
    build_button = button
    button.text = "Construire une ferme · 100"
    button.position = Vector2(28,1040)
    button.size = Vector2(664,82)
    button.add_theme_font_size_override("font_size", 28)
    button.pressed.connect(build_farm)
    layer.add_child(button)
    var save := Button.new()
    save.text = "Sauvegarder"
    save.position = Vector2(28,1140)
    save.size = Vector2(664,72)
    save.add_theme_font_size_override("font_size", 26)
    save.pressed.connect(save_game)
    layer.add_child(save)
    status_label = Label.new()
    status_label.position = Vector2(28, 1220)
    status_label.add_theme_font_size_override("font_size", 20)
    layer.add_child(status_label)
    var pause_button := Button.new()
    pause_button.text = "Pause"
    pause_button.position = Vector2(535, 18)
    pause_button.size = Vector2(155, 48)
    pause_button.pressed.connect(func():
        paused = not paused
        pause_button.text = "Reprendre" if paused else "Pause"
    )
    layer.add_child(pause_button)

func build_farm() -> void:
    if treasury < 100 or farms >= 4:
        return
    treasury -= 100
    draw_farm(farms)
    farms += 1
    refresh()
    save_game()

func refresh() -> void:
    if build_button:
        build_button.disabled = treasury < 100 or farms >= 4
    if hud:
        hud.text = "Trésor : %d   |   Population : %d\nFermes : %d/4   |   +%d /s" % [int(treasury), population, farms, 2+farms*3]

func save_game() -> void:
    var cfg := ConfigFile.new()
    cfg.set_value("meta","version",SAVE_VERSION)
    cfg.set_value("nation","treasury",treasury)
    cfg.set_value("nation","population",population)
    cfg.set_value("nation","farms",farms)
    var result := cfg.save(SAVE_PATH)
    if status_label:
        status_label.text = "Sauvegarde réussie" if result == OK else "Erreur de sauvegarde : %d" % result

func load_game() -> void:
    if not FileAccess.file_exists(SAVE_PATH):
        return
    var cfg := ConfigFile.new()
    var result := cfg.load(SAVE_PATH)
    if result != OK:
        push_warning("Sauvegarde illisible : %d" % result)
        return
    var version := int(cfg.get_value("meta","version",1))
    if version != SAVE_VERSION:
        push_warning("Version de sauvegarde incompatible")
        return
    var money := float(cfg.get_value("nation","treasury",1000))
    var people := int(cfg.get_value("nation","population",100))
    var count := int(cfg.get_value("nation","farms",0))
    if not is_finite(money) or money < 0 or people < 0 or count < 0 or count > 4:
        push_warning("Sauvegarde invalide")
        return
    treasury = money
    population = people
    farms = count

func draw_farm(index: int) -> void:
    var x := 1.5 + float(index % 2) * 2.0
    var z := 1.5 + float(index / 2) * 2.0
    box_at(Vector3(x,0.15,z), Vector3(1.6,0.3,1.6), Color("#a57b44"))
    for j in range(3):
        box_at(Vector3(x-0.5+j*0.5,0.4,z), Vector3(0.18,0.3,1.3), Color("#8ac454"))
