extends TextureRect

var hidden_y: float
var tween: Tween


func _ready() -> void:
	hidden_y = position.y
	AutoloadMain.mark_rober.connect(_on_mark_rober)


# Runs when the player buys something built by Mark Rober: slide up, wait, slide back down.
func _on_mark_rober() -> void:
	# If he's still moving from the last build, start over from where he is.
	if tween:
		tween.kill()
	var shown_y := get_viewport_rect().size.y - size.y
	tween = create_tween().set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "position:y", shown_y, 0.5).set_ease(Tween.EASE_OUT)
	tween.tween_interval(2.0)
	tween.tween_property(self, "position:y", hidden_y, 0.5).set_ease(Tween.EASE_IN)
