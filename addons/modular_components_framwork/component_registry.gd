extends Node
class_name Component_Registry

var registry: Dictionary = {}

@export var COMPONENT_FOLDER := "res://components/"

func _ready() -> void:
	_scan_components(COMPONENT_FOLDER)
	print("ComponentRegistry: Loaded component IDs → ", registry.keys())

func _scan_components(path: String) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		push_error("Component_Registry: Cannot open folder: " + path)
		return
		
	for file in dir.get_files():
		if file.ends_with(".gd"):
			var full_path := path + "/" + file
			var script := load(full_path)
			if script == null:
				continue
			var id := script.get_class()
			# fallback if get_class() is empty or returns "GDScript"
			if id == "" or id == "GDScript":
				id = file.get_basename()
			registry[id] = script
			
	for subdir in dir.get_directories():
		_scan_components(path + "/" + subdir)


func has(id: String) -> bool:
	return registry.has(id)


func get_component_by_id(id: String) -> Script:
	return registry.get(id)
