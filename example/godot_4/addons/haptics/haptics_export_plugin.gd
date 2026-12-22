@tool
extends EditorPlugin

var export_plugin: AndroidExportPlugin


func _enter_tree():
	export_plugin = AndroidExportPlugin.new()
	add_export_plugin(export_plugin)


func _exit_tree():
	remove_export_plugin(export_plugin)
	export_plugin = null


class AndroidExportPlugin extends EditorExportPlugin:
	func _get_name():
		return "Haptics"


	func _supports_platform(platform):
		return platform is EditorExportPlatformAndroid


	# Paths are relative to "res://addons"
	func _get_android_libraries(_platform, _debug):
		return PackedStringArray(["haptics/haptics-release.aar"])
