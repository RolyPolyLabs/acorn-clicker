extends Node

var acorns = 0
var click_value = 1
var squirrel = 0
var clicks = 0
func _ready() -> void:
	var timer := Timer.new()
	timer.wait_time = 1.0
	timer.autostart = true
	timer.timeout.connect(_on_second)
	add_child(timer)

func _on_second() -> void:
	acorns += squirrel
