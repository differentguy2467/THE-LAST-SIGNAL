extends CanvasLayer

@onready var title_label = $Panel/MarginContainer/VBoxContainer/Title
@onready var date_label = $Panel/MarginContainer/VBoxContainer/ResearchDate
@onready var research_text = $Panel/MarginContainer/VBoxContainer/ResearchText
@onready var close_button = $Panel/MarginContainer/VBoxContainer/CloseButton
@onready var animation_player = $AnimationPlayer

func _ready():
	hide()
	close_button.pressed.connect(close_panel)
	
func open_document(document_title: String, research_date: String, content: String):
	title_label.text = document_title
	date_label.text = research_date
	research_text.text = content
	show()
	animation_player.play("open")
	
func close_panel():
	animation_player.play("close")
	await animation_player.animation_finished
	hide()
