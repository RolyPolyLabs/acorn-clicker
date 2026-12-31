extends Panel
@onready var shop_page: Control = $MarginContainer/VBoxContainer/Shop_Page
@onready var manager_page: Control = $MarginContainer/VBoxContainer/Manager_Page
@onready var shop_button: Button = $MarginContainer/VBoxContainer/HBoxContainer/Shop_Button
@onready var manager_button: Button = $MarginContainer/VBoxContainer/HBoxContainer/Manager_Button
@onready var settings_page: Control = $MarginContainer/VBoxContainer/Settings_Page
@onready var settings_button: Button = $MarginContainer/VBoxContainer/HBoxContainer/Settings_Button


func _on_shop_pressed() -> void:
	shop_page.show()
	manager_page.hide()
	settings_page.hide()
	shop_button.disabled = true
	manager_button.disabled = false
	settings_button.disabled = false
	
	

func _on_manager_pressed() -> void:
	shop_page.hide()
	manager_page.show()
	settings_page.hide()
	manager_button.disabled = true
	shop_button.disabled = false
	settings_button.disabled = false

func _on_settings_pressed() -> void:
	settings_page.show()
	manager_page.hide()
	shop_page.hide()
	manager_button.disabled = false
	shop_button.disabled = false
	settings_button.disabled = true
