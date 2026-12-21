extends SceneTree

func _initialize() -> void:
	var packed := load("res://scenes/main.tscn") as PackedScene
	if packed == null:
		push_error("SMOKE TEST FAILED: main scene could not be loaded.")
		quit(1)
		return

	var superman_scene := load("res://assets/characters/superman_textured_rigged.glb")
	var hulk_scene := load("res://assets/characters/hulk_rigged.glb")
	if not superman_scene is PackedScene:
		push_error("SMOKE TEST FAILED: Superman GLB did not import as a PackedScene.")
		quit(1)
		return
	if not hulk_scene is PackedScene:
		push_error("SMOKE TEST FAILED: Hulk GLB did not import as a PackedScene.")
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

	print("SMOKE TEST PASSED: scene, Superman GLB, Hulk GLB and fighter instances loaded.")
	quit(0)
