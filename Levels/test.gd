
extends Control

var questions: Array = []

@onready var PaperAppear: AnimationPlayer = $PaperAppear

@onready var question_texts: Array[RichTextLabel] = [
	$Paper/Question1,
	$Paper/Question2,
	$Paper/Question3
]

@onready var options_lists: Array[ItemList] = [
	$Paper/Question1/ItemList,
	$Paper/Question2/ItemList,
	$Paper/Question3/ItemList
]


func appear() -> void:
	visible = true
	PaperAppear.play("paper_move")


func _ready() -> void:

	# Load JSON
	var file = FileAccess.open(
		"res://Dialogues/questions.json",
		FileAccess.READ
	)

	if file == null:
		push_error("Could not open questions.json")
		return

	var data = JSON.parse_string(file.get_as_text())

	if data == null:
		push_error("Invalid JSON")
		return

	questions = data["questions"]
	display_question()

	PaperAppear.play("paper_move")


func display_question() -> void:

	for i in range(min(questions.size(), question_texts.size())):

		var question = questions[i]
		question_texts[i].text = question["question"]
		# Clear old options
		options_lists[i].clear()
		for option in question["options"]:
			options_lists[i].add_item(option)
