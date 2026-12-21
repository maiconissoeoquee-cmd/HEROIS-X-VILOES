extends CharacterBody3D
class_name Fighter

signal hit_attempt(attacker: Fighter, damage: int, reach: float)
signal health_updated(character: Fighter)

const GRAVITY: float = 22.0
var display_name: String = "Fighter"
var is_player: bool = false
var health: int = 100
var blocking: bool = false
var facing: float = 1.0
var _move_axis: float = 0.0
var _jump_queued: bool = false
var _stun_time: float = 0.0
var _attack_time: float = 0.0
var _attack_duration: float = 0.34
var _attack_cooldown: float = 0.0
var _attack_resolved: bool = false
var _attack_damage: int = 0
var _attack_reach: float = 0.0
var _elapsed: float = 0.0
var _visual_pivot: Node3D
var _model_root: Node3D

func _ready() -> void:
	collision_layer = 2
	collision_mask = 1
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.38
	capsule.height = 1.82
	var collision := CollisionShape3D.new()
	collision.shape = capsule
	collision.position.y = 0.91
	add_child(collision)
	_visual_pivot = Node3D.new()
	_visual_pivot.name = "VisualPivot"
	add_child(_visual_pivot)

func configure(character_name: String, glb_path: String, player_controlled: bool, fallback_color: Color) -> void:
	display_name = character_name
	is_player = player_controlled
	_model_root = Node3D.new()
	_model_root.name = "ImportedCharacter"
	_visual_pivot.add_child(_model_root)
	var loaded: Resource = null
	if ResourceLoader.exists(glb_path):
		loaded = load(glb_path)
	if loaded is PackedScene:
		var imported_model := (loaded as PackedScene).instantiate()
		if imported_model is Node3D:
			_model_root.add_child(imported_model)
			_play_idle_if_available(imported_model)
		else:
			imported_model.queue_free()
			_create_fallback(fallback_color)
	else:
		_create_fallback(fallback_color)
	_update_facing()

func _create_fallback(fallback_color: Color) -> void:
	var material := StandardMaterial3D.new()
	material.albedo_color = fallback_color
	material.metallic = 0.12
	material.roughness = 0.38
	var capsule_mesh := CapsuleMesh.new()
	capsule_mesh.radius = 0.38
	capsule_mesh.height = 1.82
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.mesh = capsule_mesh
	mesh_instance.material_override = material
	mesh_instance.position.y = 0.91
	_model_root.add_child(mesh_instance)

func _play_idle_if_available(root_node: Node) -> void:
	var animation_player := _find_animation_player(root_node)
	if animation_player == null:
		return
	for animation_name in animation_player.get_animation_list():
		var normalized := String(animation_name).to_lower()
		if normalized.contains("idle") or normalized.contains("stand"):
			animation_player.play(animation_name)
			return

func _find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for child in node.get_children():
		var found := _find_animation_player(child)
		if found != null:
			return found
	return null

func set_move_axis(axis: float) -> void:
	_move_axis = clampf(axis, -1.0, 1.0)

func set_blocking(value: bool) -> void:
	blocking = value

func set_facing(direction: float) -> void:
	if absf(direction) < 0.01:
		return
	facing = signf(direction)
	_update_facing()

func _update_facing() -> void:
	if _model_root == null:
		return
	_model_root.rotation.y = -PI * 0.5 if facing > 0.0 else PI * 0.5

func request_jump() -> void:
	_jump_queued = true

func request_attack(kind: String) -> bool:
	if health <= 0 or _attack_cooldown > 0.0 or _stun_time > 0.0 or blocking:
		return false
	match kind:
		"kick":
			_attack_damage = 11
			_attack_reach = 1.95
			_attack_cooldown = 0.62
		"special":
			_attack_damage = 18
			_attack_reach = 2.45
			_attack_cooldown = 1.45
		_:
			_attack_damage = 7
			_attack_reach = 1.72
			_attack_cooldown = 0.44
	_attack_duration = 0.34
	_attack_time = _attack_duration
	_attack_resolved = false
	return true

func apply_hit(damage: int, knockback_direction: float) -> void:
	if health <= 0:
		return
	var final_damage := damage
	if blocking:
		final_damage = maxi(1, roundi(float(damage) * 0.25))
	else:
		_stun_time = 0.22
	velocity.x = knockback_direction * (1.6 if blocking else 4.4)
	health = maxi(0, health - final_damage)
	health_updated.emit(self)

func _physics_process(delta: float) -> void:
	_elapsed += delta
	_attack_cooldown = maxf(0.0, _attack_cooldown - delta)
	_stun_time = maxf(0.0, _stun_time - delta)
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		if velocity.y < 0.0:
			velocity.y = 0.0
		if _jump_queued and health > 0:
			velocity.y = 8.2
	_jump_queued = false
	var axis := _move_axis
	if _stun_time > 0.0 or health <= 0:
		axis = 0.0
	velocity.x = move_toward(velocity.x, axis * (4.8 if is_player else 3.65), 28.0 * delta)
	velocity.z = 0.0
	move_and_slide()
	global_position.x = clampf(global_position.x, -7.0, 7.0)
	if _attack_time > 0.0:
		_attack_time = maxf(0.0, _attack_time - delta)
		if not _attack_resolved and _attack_time <= 0.18:
			_attack_resolved = true
			hit_attempt.emit(self, _attack_damage, _attack_reach)
	if _visual_pivot != null:
		var attack_progress := 0.0
		if _attack_time > 0.0:
			attack_progress = sin((1.0 - _attack_time / _attack_duration) * PI)
		_visual_pivot.position.y = sin(_elapsed * 2.2) * 0.018
		_visual_pivot.rotation.z = -facing * 0.18 * attack_progress
		_visual_pivot.scale = Vector3.ONE * (1.0 + attack_progress * 0.035)
