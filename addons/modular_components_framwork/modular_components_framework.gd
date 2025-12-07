@tool
extends EditorPlugin

func _enable_plugin() -> void:
	if not ProjectSettings.has_setting("autoload/component_registry"):
		add_autoload_singleton( "component_registry", "res://addons/modular_components_framwork/component_registry.gd" )
		ProjectSettings.save()
		print("Autoload 'component_registry' registered automatically.")

func _disable_plugin() -> void:
	if ProjectSettings.has_setting("autoload/component_registry"):
		remove_autoload_singleton("component_registry")
		ProjectSettings.save()

func _enter_tree():
	pass

func _exit_tree():
	pass
