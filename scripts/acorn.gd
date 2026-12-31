extends TextureButton
@onready var acorn_2: AudioStreamPlayer = $"../Acorn2"
@onready var particles: CPUParticles2D = $CPUParticles2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	AutoloadMain.acorns += AutoloadMain.click_value
	acorn_2.pitch_scale = randf_range(0.9, 1.1)
	acorn_2.play()
	AutoloadMain.clicks += 1
	pop_acorns()


# Each click gets its own burst, so fast clicks don't cut each other off.
func pop_acorns() -> void:
	var burst: CPUParticles2D = particles.duplicate()
	burst.position = get_local_mouse_position()
	add_child(burst)
	burst.finished.connect(burst.queue_free)
	burst.emitting = true
