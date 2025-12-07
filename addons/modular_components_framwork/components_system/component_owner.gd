extends Node
class_name Component_Owner

signal component_enabled(component_id: String, component_type: Component)
signal component_disabled(component_id: String, component_type: Component)
signal component_added(component_id: String, component_type: Component)
signal component_removed(component_id: String, component_type: Component)

var components: Array[Component] = []

func add_component(component_id: String = "", component: Script = null) -> bool:
	var component_type: Script = null
	
	if component_id == "" and component == null:
		return false
	
	if component_id != "":
		component_type = component_registry.get_component_by_id(component_id)
		if component_type == null:
			push_error("Component \"" + component_id + "\" does not exist!")
			return false
	else:
		component_type = component
	
	var new_component = component_type.new()
	new_component.component_owner = self
	add_child(new_component)
	components.append(new_component)
	emit_signal("component_added", component_id, new_component)
	return true

func try_remove_component(component_id: String = "", component: Component = null) -> bool:
	if component_id == "" && component == null:
		return false
	for components in get_children():
		if components.is_class("Component") && (components == component || components.is_class(component_id)):
			components.queue_free()
			emit_signal("component_removed", components)
			print_debug("Removed Component of type: \"" + components.get_class() + "\"")
			return true
	return false

func disable_component(component_id: String = "", component: Component = null) -> bool: 
	if component_id == "" && component == null:
		return false
	for components in get_children():
		if components.is_class("Component") && (components == component || components.is_class(component_id)):
			components.enabled = false
			
			print_debug("Disabled Component of type: \"" + components.get_class() + "\"")
	
	return false

func enable_component(component_id: String = "", component: Component = null) -> bool:
	if component_id == "" && component == null:
		return false
	for components in get_children():
		if components.is_class("Component") && (components == component || components.is_class(component_id)):
			components.enabled = true
			print_debug("Enabled Component of type: \"" + components.get_class() + "\"")
	
	return false

func try_get_component(component_id: String = "", component: Component = null):
	if component_id == "" && component == null:
		return null
	for components in get_children():
		if components.is_class("Component") && (components == component || components.is_class(component_id)):
			return component
	
	return null

func has_component(component_id: String = "", component: Component = null) -> bool:
	if try_get_component(component_id, component):
		return true
	else:
		return false

func list_components():
	return components

func _physics_process(delta: float) -> void:
	for component in components:
		if component.enabled:
			component._process_component_physical(delta)

func _process(delta: float) -> void:
	for component in components:
		if component.enabled:
			component._process_component(delta)
