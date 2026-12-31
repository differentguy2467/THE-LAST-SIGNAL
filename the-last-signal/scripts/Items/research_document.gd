extends Area2D

const RESEARCH_PANEL = preload("res://scenes/ui/ResearchPanel.tscn")

@export var document_title: String = "Research Notes"
@export var research_date: String = "Unknown"
@export_multiline var research_text: String = "No information available"

func interact(_player):
	var panel = get_tree().get_first_node_in_group("research_panel")
	
	if panel == null:
		panel = RESEARCH_PANEL.instantiate()
		get_tree().current_scene.add_child(panel)
		
	panel.open_document(document_title, research_date, research_text)
