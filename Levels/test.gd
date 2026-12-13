
extends Control

var questions: Array = []
var current_page_number:int=0
# One slot per question (same order as questions.json). -1 = not answered yet.
var selected_answers: Array[int] = []
var score:int=0
var total:int=0

@onready var NextButton:Button=$Paper/NextButton
@onready var PrevButton:Button=$Paper/PrevButton
@onready var SubmitButton:Button=$Paper/SubmitButton
@onready var Splatter=$Paper/Splatter

@onready var questions_per_page:int=3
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
	selected_answers.resize(questions.size())
	selected_answers.fill(-1)
	for i in range(options_lists.size()):
		options_lists[i].item_selected.connect(_on_option_selected.bind(i))
	display_question()
	PaperAppear.play("paper_move")


func display_question() -> void:

	for i in range(questions_per_page):
		
		var question_index=current_page_number*questions_per_page+i
		
		# Use text = "" rather than clear(): clear() wipes the displayed content
		# but leaves the `text` property unchanged, so re-assigning the same
		# string later is a no-op and the label stays blank.
		question_texts[i].text = ""
		options_lists[i].clear()
		
		question_texts[i].show()
		options_lists[i].show()
		
		if question_index<questions.size():
			
			var question = questions[question_index]
			question_texts[i].show()
			options_lists[i].show()
			
			question_texts[i].text = question["question"]

			for option in question["options"]:
				options_lists[i].add_item(option)
			# Restore the previously chosen option (select() does not emit item_selected)
			if selected_answers[question_index]!=-1:
				options_lists[i].select(selected_answers[question_index])
				
		else:
			question_texts[i].hide()
			options_lists[i].hide()
			#question_texts[i].clear()
			#options_lists[i].clear()
			
	Splatter.show_page(current_page_number)
	update_navigation()
		

func update_navigation()->void:
	PrevButton.visible=current_page_number>0
	
	NextButton.visible=((current_page_number+1)
	*questions_per_page<questions.size())
	SubmitButton.visible=not selected_answers.has(-1)
	


func _on_next_button_pressed() -> void:
	if (current_page_number+1)*questions_per_page<questions.size():
		current_page_number+=1
		display_question()
		

func _on_prev_button_pressed() -> void:
	if current_page_number>0:
		current_page_number-=1
		display_question()


func _on_option_selected(option_index:int, slot:int) -> void:
	var question_index=current_page_number*questions_per_page+slot
	selected_answers[question_index]=option_index
	update_navigation()


func _on_submit_button_pressed() -> void:
	score=0
	total=questions.size()
	for i in range(total):
		if selected_answers[i]==int(questions[i]["correct_index"]):
			score+=1
	print("Score: ", score, "/", total)
