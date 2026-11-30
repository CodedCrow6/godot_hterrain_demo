tool
extends EditorScript

const HTerrain = preload("../hterrain.gd")
const AutoTexturing = preload("./auto_texturing.gd")


# Run this script from Godot's Script Editor while the terrain scene is open.
# It uses the selected HTerrain (or a selected child of one); if nothing
# relevant is selected, it searches the current edited scene for the first one.
func _run():
	var terrain = _find_selected_terrain()
	if terrain == null:
		terrain = _find_terrain(get_scene())

	if terrain == null:
		push_error("Auto-texturing: select an HTerrain node or open a scene containing one")
		return

	var generator = AutoTexturing.new()
	var success = generator.generate(terrain)
	if success:
		print("Auto-texturing completed for HTerrain: ", terrain.name)
	else:
		push_error("Auto-texturing failed; see the preceding errors")


func _find_selected_terrain():
	var selection = get_editor_interface().get_selection()
	for node in selection.get_selected_nodes():
		var current = node
		while current != null:
			if current is HTerrain:
				return current
			current = current.get_parent()
	return null


func _find_terrain(node):
	if node == null:
		return null
	if node is HTerrain:
		return node
	for child in node.get_children():
		var terrain = _find_terrain(child)
		if terrain != null:
			return terrain
	return null
