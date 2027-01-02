extends Button

@export var cost: int = 0
# On: the price is paid in gold acorns instead of brown ones.
@export var costs_gold := false
# Called when the node enters the scene tree for the first time.
@export var add: int = 0
@export var squirrel: int = 0
@export var storehouse: int = 0
@export var limit : int = 0
# On for the Mark Rober button: buying it unlocks everything that needs him.
@export var gives_mark_rober := false
# On: this can't be bought until the player has Mark Rober.
@export var requires_mark_rober := false
var amount = 0
var price_line := 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var money = AutoloadMain.gold_acorns if costs_gold else AutoloadMain.acorns
	disabled = is_sold_out() or is_locked() or money < cost


func is_locked() -> bool:
	return requires_mark_rober and not AutoloadMain.has_mark_rober


# A limit of 0 means you can buy as many as you want.
func is_sold_out() -> bool:
	return limit > 0 and amount >= limit


func _ready() -> void:
	# Find which line of the text is the price (the last one with an acorn in it).
	var lines = text.split("\n")
	price_line = lines.size() - 1
	for i in lines.size():
		if "🌰" in lines[i] or "🌟" in lines[i]:
			price_line = i
	update_text()

func _on_pressed() -> void:
		amount +=1
		if gives_mark_rober:
			AutoloadMain.has_mark_rober = true
		# He shows up to build anything that needs him.
		if requires_mark_rober:
			AutoloadMain.mark_rober.emit()
		if costs_gold:
			AutoloadMain.gold_acorns -= cost
		else:
			AutoloadMain.acorns -= cost
		AutoloadMain.click_value += add
		AutoloadMain.owned_squirrels += squirrel
		# Each storehouse makes mining squirrels earn 1.1 times as much.
		AutoloadMain.nut_multiplier *= pow(1.1, storehouse)
		cost = ceili(cost * 1.15      )
		update_text()
	
func update_text() -> void:
	# Only change the price line and keep all the others.
	var lines = text.split("\n")
	if is_sold_out():
		lines[price_line] = "Sold Out"
	else:
		lines[price_line] = "%d %s" % [cost, "🌟" if costs_gold else "🌰"]
	text = "\n".join(lines)
