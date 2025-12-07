extends Node
class_name Component

# The owner is explicitly assigned by Component_Owner
var component_owner: Component_Owner

var enabled: bool = true

func _process_component_physical(delta: float) -> void:
	pass

func _process_component(delta: float) -> void:
	pass

# Optional: validation in _enter_tree (not required for registration)
func _enter_tree() -> void:
	if not component_owner:
		var parent_node = get_parent()
		if parent_node and parent_node.is_class("Component_Owner"):
			component_owner = parent_node
			if self not in component_owner.components:
				component_owner.components.append(self)
		else:
			printerr("Warning: \"" + str(self) + "\" has no assigned Component_Owner. Current parent: " + (parent_node.get_class() if parent_node else "null"))
