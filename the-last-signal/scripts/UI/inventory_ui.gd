extends PanelContainer

@onready var item_grid: GridContainer = $MarginContainer/VBoxContainer/Itemgrid
@onready var empty_label: Label = $MarginContainer/VBoxContainer/EmptyLabel
@onready var close_button: Button = $MarginContainer/VBoxContainer/HBoxContainer/CloseButton
@onready var inventory_animation = $InventoryAnimation
@onready var description_label: Label = $MarginContainer/VBoxContainer/ItemDescription
@onready var equip_button: Button = $MarginContainer/VBoxContainer/EquipButton

var selected_item_id: String = ""
var item_icons = {
	"outskirts_key": preload("res://assets/rpg-pixel-pack-main/equipment/key.png"),
	"research_paper": preload("res://assets/rpg-pixel-pack-main/equipment/book-1.png")
}

var item_descriptions = {
	"torch": "Provides light in dark areas.",
	"outskirts_key": "The key that unlocks the next chapter.",
	"research_paper": "Contains information about the mysterious signal.",
	"bat": "A sturdy bat. Useful for defending yourself against hostile enemies. Press A to attack."
}

func _ready():
	visible = false
	
	GameManager.inventory_changed.connect(refresh_inventory)
	
	close_button.pressed.connect(close_inventory)
	
	refresh_inventory()
	
	pivot_offset = size / 2
	modulate.a = 0.0
	scale = Vector2(0.94, 0.94)
	var torch_sheet = preload("res://assets/rpg-pixel-pack-main/docs/pack/animations/torches/torch_stand.png")
	
	var torch_icon = AtlasTexture.new()
	torch_icon.atlas = torch_sheet
	@warning_ignore("integer_division")
	torch_icon.region = Rect2(0, 0, torch_sheet.get_width() / 4, torch_sheet.get_height())
	
	item_icons["torch"] = torch_icon
	
	var bat_sheet = preload("res://assets/PostApocalypse_AssetPack_v1.1.2/Character/Bat/Bat_down_idle-and-run-Sheet6.png")
	
	var bat_icon = AtlasTexture.new()
	bat_icon.atlas = bat_sheet
	bat_icon.region = Rect2(0, 0, 17, 11)
	
	item_icons["bat"] = bat_icon
	
	equip_button.pressed.connect(equip_selected_item)
	equip_button.disabled = true

func open_inventory():
	visible = true
	refresh_inventory()
	inventory_animation.play("open_inventory")
	
func close_inventory():
	if not visible:
		return
		
	inventory_animation.play("close_inventory")
	await inventory_animation.animation_finished
	visible = false
	
	if visible:
		refresh_inventory()
	
func refresh_inventory():
	for child in item_grid.get_children():
		child.queue_free()
		
	var inventory = GameManager.inventory
	
	empty_label.visible = inventory.is_empty()
	item_grid.visible = not inventory.is_empty()
	
	for item_id in inventory:
		var amount = inventory[item_id]
		create_item_slot(item_id, amount)
		
	if not inventory.has(selected_item_id):
		selected_item_id = ""
		
	update_slot_highlights()
	
func toggle_inventory():
	if visible:
		close_inventory()
	else:
		open_inventory()

func create_item_slot(item_id: String, amount: int):
	var slot = PanelContainer.new()
	slot.set_meta("item_id", item_id)
	slot.custom_minimum_size = Vector2(95, 90)
	
	var slot_style = StyleBoxFlat.new()
	slot_style.bg_color = Color("#252d32")
	slot_style.border_color = Color("#65747b")
	slot_style.set_border_width_all(2)
	slot_style.set_corner_radius_all(5)
	
	slot.add_theme_stylebox_override("panel", slot_style)
	slot.set_meta("slot_style", slot_style)
	
	var content = VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 5)
	
	var item_name = Label.new()
	item_name.text = item_id.replace("_", " ").capitalize()
	item_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item_name.add_theme_font_size_override("font_size", 14)
	
	var item_amount = Label.new()
	item_amount.text = "x" + str(amount)
	item_amount.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item_amount.add_theme_font_size_override("font_size", 12)
	
	var icon = TextureRect.new()
	icon.custom_minimum_size = Vector2(52, 52)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	
	if item_icons.has(item_id):
		icon.texture = item_icons[item_id]
	
	slot.add_child(content)
	content.add_child(item_name)
	content.add_child(item_amount)
	content.add_child(icon)
	
	slot.gui_input.connect(_on_slot_input.bind(item_id))
	item_grid.add_child(slot)
	
func _on_slot_input(event: InputEvent, item_id: String):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			selected_item_id = item_id
			update_equip_button()
			update_slot_highlights()
			
			description_label.text = item_descriptions.get(
				item_id, "No description available."
			)

func update_slot_highlights():
	for slot in item_grid.get_children():
		var style = slot.get_meta("slot_style")
		if slot.get_meta("item_id", "") == selected_item_id:
			style.border_color = Color("#f1c75b")
		else:
			style.border_color = Color("#65747b")

func equip_selected_item():
	if selected_item_id == "":
		return
		
	if selected_item_id == "bat":
		if GameManager.equipped_item == "bat":
			GameManager.equipped_item = ""
			print("Bat unequipped!")
		else:
			GameManager.equipped_item = "bat"
			print("Bat equipped!")
			
	update_equip_button()
	
func update_equip_button():
	if selected_item_id == "bat":
		if GameManager.equipped_item == "bat":
			equip_button.text = "Unequip"
		else:
			equip_button.text = "Equip"
			
		equip_button.disabled = false
	else:
		equip_button.text = "Equip"
		equip_button.disabled = true
		
