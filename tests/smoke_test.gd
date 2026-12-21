extends SceneTree

func _initialize() -> void:
	var packed := load("res://scenes/main.tscn") as PackedScene
	if packed == null:
		push_error("SMOKE TEST FAILED: main scene could not be loaded.")
		quit(1)
		return
	var instance := packed.instantiate()
	root.add_child(instance)
	call_deferred("_verify_scene", instance)

func _verify_scene(instance: Node) -> void:
	if not instance.has_node("Player") or not instance.has_node("Enemy"):
		push_error("SMOKE TEST FAILED: fighter nodes were not created.")
		quit(1)
		return
	if not ResourceLoader.exists("res://assets/characters/superman_textured_rigged.glb"):
		push_error("SMOKE TEST FAILED: Superman GLB is missing.")
		quit(1)
		return
	if not ResourceLoader.exists("res://assets/characters/hulk_rigged.glb"):
		push_error("SMOKE TEST FAILED: Hulk GLB is missing.")
		quit(1)
		return
	print("SMOKE TEST PASSED: arena, fighters and selected GLB paths are available.")
	quit(0)
