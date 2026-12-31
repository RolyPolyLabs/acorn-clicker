extends Button

@export var cost: int = 0
# Called when the node enters the scene tree for the first time.
@export var add: int = 0
@export var squirrel: int = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if AutoloadMain.acorns < cost:
		disabled = true
	if AutoloadMain.acorns >= cost:
		disabled = false


func _ready() -> void:
	update_text()

func _on_pressed() -> void:
	AutoloadMain.acorns -= cost
	AutoloadMain.click_value += add
	AutoloadMain.squirrel += squirrel
	cost = ceili(cost * 1.15      )
	update_text()
	
func update_text() -> void:
	var title = text.split("\n")[0]
	text = "%s\n%d 🌰" % [title, cost]
