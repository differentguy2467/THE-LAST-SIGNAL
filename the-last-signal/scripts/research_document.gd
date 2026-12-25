extends Area2D

@export var document_title: String = "Research Notes"
@export var research_date: String = "Unknown"
@export_multiline var research_text: String = "No information available"

func interact(_player):
	print("Reading: ", document_title)
	print("Date: ", research_date)
	print(research_text)
