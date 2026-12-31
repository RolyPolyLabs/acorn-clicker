extends CheckBox

const MASTER_BUS := 0


func _ready() -> void:
	# Match the tick to whether sound is on right now.
	set_pressed_no_signal(not AudioServer.is_bus_mute(MASTER_BUS))
	toggled.connect(_on_sound_toggled)


func _on_sound_toggled(sound_on: bool) -> void:
	AudioServer.set_bus_mute(MASTER_BUS, not sound_on)
