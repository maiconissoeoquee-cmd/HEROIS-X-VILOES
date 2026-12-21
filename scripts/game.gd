extends Node3D

const FIGHTER_SCRIPT = preload("res://scripts/fighter.gd")
const ROUND_LENGTH: float = 99.0
var player
var enemy
var _round_time: float = ROUND_LENGTH
var _cpu_attack_timer: float = 1.0
var _round_over: bool = false
var _touch_axis: float = 0.0
var _touch_block: bool = false
var _player_bar: ProgressBar
var _enemy_bar: ProgressBar
var _timer_label: Label
var _message_label: Label
var _player_name_label: Label
var _enemy_name_label: Label

func _ready() -> void:
	_build_stage()
	_spawn_fighters()
	_build_hud()
	_update_hud()

func _process(delta: float) -> void:
	if _round_over:
		return
	_round_time = maxf(0.0, _round_time - delta)
	_update_player_input()
	_update_cpu(delta)
	_update_hud()
	if _round_time <= 0.0:
		if player.health > enemy.health:
			_finish_round(player.display_name + " VENCEU!")
		elif enemy.health > player.health:
			_finish_round(enemy.display_name + " VENCEU!")
		else:
			_finish_round("EMPATE!")

func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey:
		return
	var key_event := event as InputEventKey
	if not key_event.pressed or key_event.echo or _round_over or player == null:
		return
	match key_event.keycode:
		KEY_J:
			player.request_attack("punch")
		KEY_K:
			player.request_attack("kick")
		KEY_U:
			player.request_attack("special")
		KEY_W, KEY_SPACE, KEY_UP:
			player.request_jump()

func _update_player_input() -> void:
	var left_held := Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT) or _touch_axis < -0.1
	var right_held := Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT) or _touch_axis > 0.1
	player.set_move_axis(float(right_held) - float(left_held))
	player.set_blocking(Input.is_key_pressed(KEY_L) or _touch_block)
	var difference: float = enemy.global_position.x - player.global_position.x
	player.set_facing(signf(difference))
	enemy.set_facing(-signf(difference))

func _update_cpu(delta: float) -> void:
	_cpu_attack_timer = maxf(0.0, _cpu_attack_timer - delta)
	var difference: float = player.global_position.x - enemy.global_position.x
	var distance := absf(difference)
	enemy.set_move_axis(signf(difference) if distance > 1.62 else 0.0)
	if distance < 2.35 and _cpu_attack_timer <= 0.0:
		enemy.request_attack("kick" if randf() > 0.45 else "punch")
		_cpu_attack_timer = randf_range(0.9, 1.55)

func _spawn_fighters() -> void:
	player = FIGHTER_SCRIPT.new()
	player.name = "Player"
	add_child(player)
	player.global_position = Vector3(-3.15, 0.0, 0.0)
	player.configure("SUPERMAN", "res://assets/characters/superman_textured_rigged.glb", true, Color(0.12, 0.38, 0.95))
	player.health_updated.connect(_on_health_updated)
	player.hit_attempt.connect(_on_hit_attempt)
	enemy = FIGHTER_SCRIPT.new()
	enemy.name = "Enemy"
	add_child(enemy)
	enemy.global_position = Vector3(3.15, 0.0, 0.0)
	enemy.configure("HULK", "res://assets/characters/hulk_rigged.glb", false, Color(0.18, 0.72, 0.26))
	enemy.health_updated.connect(_on_health_updated)
	enemy.hit_attempt.connect(_on_hit_attempt)
	player.set_facing(1.0)
	enemy.set_facing(-1.0)

func _on_hit_attempt(attacker: Fighter, damage: int, reach: float) -> void:
	if _round_over:
		return
	var target = enemy if attacker == player else player
	var distance := absf(target.global_position.x - attacker.global_position.x)
	var same_lane := absf(target.global_position.z - attacker.global_position.z) < 1.0
	var facing_target: bool = attacker.facing * (target.global_position.x - attacker.global_position.x) > 0.0
	if distance <= reach + 0.42 and same_lane and facing_target:
		target.apply_hit(damage, attacker.facing)

func _on_health_updated(_character: Fighter) -> void:
	_update_hud()
	if player.health <= 0:
		_finish_round(enemy.display_name + " VENCEU!")
	elif enemy.health <= 0:
		_finish_round(player.display_name + " VENCEU!")

func _finish_round(result_text: String) -> void:
	if _round_over:
		return
	_round_over = true
	player.set_move_axis(0.0)
	enemy.set_move_axis(0.0)
	_message_label.text = result_text + "\nTOQUE EM REINICIAR"
	_message_label.visible = true

func _restart_round() -> void:
	if is_instance_valid(player):
		remove_child(player)
		player.queue_free()
	if is_instance_valid(enemy):
		remove_child(enemy)
		enemy.queue_free()
	_round_time = ROUND_LENGTH
	_cpu_attack_timer = 1.0
	_round_over = false
	_message_label.visible = false
	_spawn_fighters()
	_update_hud()

func _build_stage() -> void:
	var world := WorldEnvironment.new()
	world.name = "WorldEnvironment"
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.018, 0.028, 0.065)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.62, 0.72, 1.0)
	environment.ambient_light_energy = 0.72
	world.environment = environment
	add_child(world)
	var key_light := DirectionalLight3D.new()
	key_light.rotation_degrees = Vector3(-32.0, -24.0, 0.0)
	key_light.light_energy = 2.2
	key_light.shadow_enabled = true
	add_child(key_light)
	var rim_light := OmniLight3D.new()
	rim_light.position = Vector3(-5.0, 3.2, 1.8)
	rim_light.light_color = Color(0.22, 0.42, 1.0)
	rim_light.light_energy = 2.6
	rim_light.omni_range = 10.0
	add_child(rim_light)
	var warm_light := OmniLight3D.new()
	warm_light.position = Vector3(5.0, 3.0, 1.4)
	warm_light.light_color = Color(1.0, 0.28, 0.12)
	warm_light.light_energy = 2.1
	warm_light.omni_range = 9.0
	add_child(warm_light)
	var floor_material := _make_material(Color(0.055, 0.075, 0.12), 0.42, 0.22)
	_add_box("ArenaFloor", Vector3(0.0, -0.18, 0.0), Vector3(16.0, 0.36, 4.2), floor_material, true)
	var trim_material := _make_material(Color(0.08, 0.62, 0.95), 0.2, 0.35)
	_add_box("FrontNeonTrim", Vector3(0.0, 0.015, 2.12), Vector3(15.6, 0.055, 0.06), trim_material, false)
	_add_box("BackNeonTrim", Vector3(0.0, 0.015, -2.12), Vector3(15.6, 0.055, 0.06), trim_material, false)
	var dark_building := _make_material(Color(0.035, 0.055, 0.105), 0.25, 0.6)
	for i in range(11):
		var x := float(i - 5) * 2.2
		var height := 4.0 + float((i * 7) % 5) * 0.72
		_add_box("Skyline_%02d" % i, Vector3(x, height * 0.5 - 0.15, -5.4), Vector3(1.75, height, 0.9), dark_building, false)
		for row in range(3):
			var window_material := _make_material(Color(0.12, 0.32, 0.58) if (i + row) % 2 == 0 else Color(0.5, 0.19, 0.12), 0.0, 0.32)
			window_material.emission_enabled = true
			window_material.emission = window_material.albedo_color * 0.7
			_add_box("Window_%02d_%02d" % [i, row], Vector3(x, 0.8 + float(row) * 1.0, -4.9), Vector3(0.72, 0.11, 0.035), window_material, false)
	var pillar_material := _make_material(Color(0.07, 0.1, 0.18), 0.5, 0.28)
	_add_box("LeftPillar", Vector3(-7.35, 1.55, -0.35), Vector3(0.42, 3.1, 0.55), pillar_material, false)
	_add_box("RightPillar", Vector3(7.35, 1.55, -0.35), Vector3(0.42, 3.1, 0.55), pillar_material, false)
	var camera := Camera3D.new()
	camera.name = "FightCamera"
	camera.position = Vector3(0.0, 3.45, 14.2)
	camera.fov = 37.0
	camera.look_at(Vector3(0.0, 1.25, 0.0), Vector3.UP)
	add_child(camera)
	camera.current = true

func _make_material(color: Color, metallic: float, roughness: float) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.metallic = metallic
	material.roughness = roughness
	return material

func _add_box(box_name: String, position: Vector3, size: Vector3, material: Material, collision: bool) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var visual := MeshInstance3D.new()
	visual.name = box_name
	visual.mesh = mesh
	visual.material_override = material
	visual.position = position
	add_child(visual)
	if collision:
		var body := StaticBody3D.new()
		body.name = box_name + "Collision"
		body.position = position
		var shape := BoxShape3D.new()
		shape.size = size
		var collision_shape := CollisionShape3D.new()
		collision_shape.shape = shape
		body.add_child(collision_shape)
		add_child(body)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	layer.name = "HUD"
	layer.layer = 5
	add_child(layer)
	var ui := Control.new()
	ui.name = "Interface"
	ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(ui)
	_player_name_label = _make_label(ui, "SUPERMAN", Vector2(42, 10), Vector2(360, 26), 22, HORIZONTAL_ALIGNMENT_LEFT)
	_enemy_name_label = _make_label(ui, "HULK", Vector2(878, 10), Vector2(360, 26), 22, HORIZONTAL_ALIGNMENT_RIGHT)
	_player_bar = _make_health_bar(ui, Vector2(42, 40), Vector2(360, 24), Color(0.12, 0.45, 1.0))
	_enemy_bar = _make_health_bar(ui, Vector2(878, 40), Vector2(360, 24), Color(0.18, 0.78, 0.25))
	_timer_label = _make_label(ui, "99", Vector2(594, 20), Vector2(92, 48), 34, HORIZONTAL_ALIGNMENT_CENTER)
	_message_label = _make_label(ui, "", Vector2(350, 110), Vector2(580, 88), 30, HORIZONTAL_ALIGNMENT_CENTER)
	_message_label.visible = false
	_make_hold_button(ui, "◀", Vector2(38, 590), Vector2(82, 76), "left")
	_make_hold_button(ui, "▶", Vector2(128, 590), Vector2(82, 76), "right")
	_make_tap_button(ui, "PULO", Vector2(222, 590), Vector2(92, 76), "jump")
	_make_tap_button(ui, "SOCO", Vector2(892, 590), Vector2(88, 76), "punch")
	_make_tap_button(ui, "CHUTE", Vector2(988, 590), Vector2(88, 76), "kick")
	_make_tap_button(ui, "ESPECIAL", Vector2(1084, 590), Vector2(116, 76), "special")
	_make_hold_button(ui, "DEFESA", Vector2(985, 500), Vector2(105, 66), "block")
	_make_tap_button(ui, "REINICIAR", Vector2(552, 642), Vector2(176, 54), "restart")
	_make_label(ui, "A/D ou setas | J SOCO | K CHUTE | U ESPECIAL | L DEFESA", Vector2(330, 670), Vector2(620, 26), 14, HORIZONTAL_ALIGNMENT_CENTER)

func _make_label(parent: Control, text_value: String, position: Vector2, size: Vector2, font_size: int, alignment: HorizontalAlignment) -> Label:
	var label := Label.new()
	label.text = text_value
	label.position = position
	label.size = size
	label.horizontal_alignment = alignment
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color(0.94, 0.97, 1.0))
	label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.8))
	label.add_theme_constant_override("shadow_offset_x", 2)
	label.add_theme_constant_override("shadow_offset_y", 2)
	parent.add_child(label)
	return label

func _make_health_bar(parent: Control, position: Vector2, size: Vector2, fill_color: Color) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.position = position
	bar.size = size
	bar.min_value = 0.0
	bar.max_value = 100.0
	bar.value = 100.0
	bar.show_percentage = false
	var background := StyleBoxFlat.new()
	background.bg_color = Color(0.025, 0.035, 0.06, 0.95)
	background.set_corner_radius_all(5)
	var fill := StyleBoxFlat.new()
	fill.bg_color = fill_color
	fill.set_corner_radius_all(5)
	bar.add_theme_stylebox_override("background", background)
	bar.add_theme_stylebox_override("fill", fill)
	parent.add_child(bar)
	return bar

func _make_button(parent: Control, text_value: String, position: Vector2, size: Vector2) -> Button:
	var button := Button.new()
	button.text = text_value
	button.position = position
	button.size = size
	button.focus_mode = Control.FOCUS_NONE
	button.add_theme_font_size_override("font_size", 20)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.035, 0.065, 0.12, 0.88)
	normal.border_color = Color(0.18, 0.58, 0.9, 0.95)
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(12)
	var pressed := StyleBoxFlat.new()
	pressed.bg_color = Color(0.12, 0.25, 0.39, 0.96)
	pressed.border_color = Color(0.42, 0.8, 1.0, 1.0)
	pressed.set_border_width_all(2)
	pressed.set_corner_radius_all(12)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", pressed)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", Color(0.96, 0.98, 1.0))
	button.add_theme_color_override("font_pressed_color", Color.WHITE)
	parent.add_child(button)
	return button

func _make_hold_button(parent: Control, text_value: String, position: Vector2, size: Vector2, action: String) -> void:
	var button := _make_button(parent, text_value, position, size)
	button.button_down.connect(func(): _on_hold_action(action, true))
	button.button_up.connect(func(): _on_hold_action(action, false))

func _make_tap_button(parent: Control, text_value: String, position: Vector2, size: Vector2, action: String) -> void:
	var button := _make_button(parent, text_value, position, size)
	button.pressed.connect(func(): _on_tap_action(action))

func _on_hold_action(action: String, pressed: bool) -> void:
	match action:
		"left":
			_touch_axis = -1.0 if pressed else (1.0 if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT) else 0.0)
		"right":
			_touch_axis = 1.0 if pressed else (-1.0 if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT) else 0.0)
		"block":
			_touch_block = pressed

func _on_tap_action(action: String) -> void:
	if _round_over and action != "restart":
		return
	match action:
		"jump":
			player.request_jump()
		"punch":
			player.request_attack("punch")
		"kick":
			player.request_attack("kick")
		"special":
			player.request_attack("special")
		"restart":
			_restart_round()

func _update_hud() -> void:
	if not is_instance_valid(_player_bar) or player == null or enemy == null:
		return
	_player_bar.value = player.health
	_enemy_bar.value = enemy.health
	_timer_label.text = str(int(ceil(_round_time)))
	_player_name_label.text = player.display_name
	_enemy_name_label.text = enemy.display_name
