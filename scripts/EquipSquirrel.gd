extends TextureButton

const ADD = preload("res://art/slot_add.png")
const ADD_PRESSED = preload("res://art/slot_add_pressed.png")
const SQUIRREL = preload("res://art/slot_squirrel.png")
const SQUIRREL_PRESSED = preload("res://art/slot_squirrel_pressed.png")

# On: a squirrel in this slot earns acorns. Turn off for other jobs.
@export var is_mining_slot := true
@export var is_gold_slot := false
var equipped := false

func _ready() -> void:
	pressed.connect(_on_slot_pressed)
	update_art()

func _on_slot_pressed() -> void:
	if equipped:
		# Take the squirrel out of this slot.
		equipped = false
		AutoloadMain.equiped_squirrels -= 1
		if is_mining_slot:
			AutoloadMain.mining_squirrels -= 1
		if is_gold_slot:
			AutoloadMain.gold_squirrels -= 1
	elif AutoloadMain.equiped_squirrels < AutoloadMain.owned_squirrels:
		# You own one that isn't in a slot yet, so put it here.
		equipped = true
		AutoloadMain.equiped_squirrels += 1
		if is_mining_slot:
			AutoloadMain.mining_squirrels += 1
		if is_gold_slot:
			AutoloadMain.gold_squirrels += 1
	update_art()

func update_art() -> void:
	texture_normal = SQUIRREL if equipped else ADD
	texture_pressed = SQUIRREL_PRESSED if equipped else ADD_PRESSED
