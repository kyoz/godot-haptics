extends Node


func _ready() -> void:
	Haptics.init()


func _on_LightBtn_pressed() -> void:
	Haptics.light()


func _on_MediumBtn_pressed() -> void:
	Haptics.medium()


func _on_HeavyBtn_pressed() -> void:
	Haptics.heavy()
