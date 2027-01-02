extends Node

var acorns = 0
var click_value = 1
var squirrel = 0
var clicks = 0
var owned_squirrels = 0
var mining_squirrels = 0
var gold_squirrels = 0
var equiped_squirrels = 0
var gold_acorns = 0
var goldacornseconds = 0
var nut_multiplier := 1.0
var leftover_acorns := 0.0
var has_mark_rober := false
signal mark_rober
func _ready() -> void:
	var timer := Timer.new()
	timer.wait_time = 1.0
	timer.autostart = true
	timer.timeout.connect(_on_second)
	add_child(timer)

func _on_second() -> void:
	# Save up fractions until they make a whole acorn.
	leftover_acorns += mining_squirrels * nut_multiplier
	var whole_acorns := floori(leftover_acorns)
	acorns += whole_acorns
	leftover_acorns -= whole_acorns
	if gold_squirrels > 0:
		goldacornseconds += 1
		if goldacornseconds >= 10:
			gold_acorns += 1
			goldacornseconds = 0
	else:
		# No gold squirrels equipped, so the 10 seconds start over.
		goldacornseconds = 0


# Shows big numbers in short form: 12345 becomes "12.3K".
func short_number(number: int) -> String:
	if number < 10000:
		return str(number)
	var units := ["", "K", "M", "B", "T", "Qa", "Qi"]
	var i := 0
	var value := float(number)
	while value >= 1000.0 and i < units.size() - 1:
		value /= 1000.0
		i += 1
	value = floorf(value * 10.0) / 10.0
	return ("%.1f" % value).trim_suffix(".0") + units[i]
