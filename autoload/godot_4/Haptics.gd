extends Node

signal on_error(error_message: String)

var haptics: Object = null


# Change this to _ready() if you want automatically init
func init() -> void:
	if Engine.has_singleton("Haptics"):
		haptics = Engine.get_singleton("Haptics")


func light() -> void:
	if not haptics:
		not_found_plugin()
		return
	
	haptics.light()


func medium() -> void:
	if not haptics:
		not_found_plugin()
		return
	
	haptics.medium()


func heavy() -> void:
	if not haptics:
		not_found_plugin()
		return
	
	haptics.heavy()


func not_found_plugin() -> void:
	print('[Haptics] Not found plugin. Please ensure that you checked Haptics plugin in the export template')
