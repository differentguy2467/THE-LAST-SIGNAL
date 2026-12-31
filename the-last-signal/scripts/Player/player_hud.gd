extends CanvasLayer

@onready var health_bar: ProgressBar = $HUDContainer/PanelContainer/VBoxContainer/HealthRow/HealthBar
@onready var energy_bar: ProgressBar = $HUDContainer/PanelContainer/VBoxContainer/EnergyRow/EnergyBar
@onready var inventory_panel = $HUDContainer/InventoryPanel

func update_hud(health: float, max_health: float, energy: float, max_energy: float):
	health_bar.max_value = max_health
	health_bar.value = health
	
	energy_bar.max_value = max_energy
	energy_bar.value = energy
	
func _unhandled_input(event):
	if event.is_action_pressed("toggle_inventory"):
		inventory_panel.toggle_inventory()
		get_viewport().set_input_as_handled()
