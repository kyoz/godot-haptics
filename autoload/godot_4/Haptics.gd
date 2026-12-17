extends Node

# See https://developer.android.com/reference/android/os/VibrationAttributes for documentation
enum AndroidVibrationUsage {
	USAGE_ACCESSIBILITY=66,
	USAGE_ALARM=17,
	USAGE_COMMUNICATION_REQUEST=65,
	USAGE_HARDWARE_FEEDBACK=50,
	USAGE_MEDIA=19,
	USAGE_NOTIFICATION=49,
	USAGE_PHYSICAL_EMULATION=34,
	USAGE_RINGTONE=33,
	USAGE_TOUCH=18,
	USAGE_UNKNOWN=0
}

signal on_error(error_message)

var haptics = null


# Change this to _ready() if you want automatically init
func init():
	if Engine.has_singleton("Haptics"):
		haptics = Engine.get_singleton("Haptics")


func light(android_usage: AndroidVibrationUsage = AndroidVibrationUsage.USAGE_UNKNOWN):
	if not haptics:
		not_found_plugin()
		return
	
	if OS.get_name() == "Android":
		haptics.light(android_usage)
	else:
		haptics.light()


func medium(android_usage: AndroidVibrationUsage = AndroidVibrationUsage.USAGE_UNKNOWN):
	if not haptics:
		not_found_plugin()
		return
	
	if OS.get_name() == "Android":
		haptics.medium(android_usage)
	else:
		haptics.medium()


func heavy(android_usage: AndroidVibrationUsage = AndroidVibrationUsage.USAGE_UNKNOWN):
	if not haptics:
		not_found_plugin()
		return
	
	if OS.get_name() == "Android":
		haptics.heavy(android_usage)
	else:
		haptics.heavy()


func not_found_plugin():
	print('[Haptics] Not found plugin. Please ensure that you checked Haptics plugin in the export template')
