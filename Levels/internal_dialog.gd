extends CanvasLayer

var dialogue={}
var display:bool=true

@onready var cooldown:Timer=$Timer
@onready var dialogue_display:RichTextLabel=$TextureRect/RichTextLabel
@onready var line_cooldown:Timer=$LineTimer
@onready var test:Control=$Test
@onready var WaitForTest:Timer=$WaitForTest

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var file=FileAccess.open("res://Dialogues/dialogue.json",FileAccess.READ)
	dialogue=JSON.parse_string(file.get_as_text())
	show_dialogue()

func show_dialogue() -> void:
	for line in dialogue["professor"]:
		line_cooldown.start()
		await  line_cooldown.timeout
		
		dialogue_display.text=line
		dialogue_display.visible_characters=0
		
		for i in range(dialogue_display.get_total_character_count()):
			dialogue_display.visible_characters=i+1
			cooldown.start()
			await cooldown.timeout
	
	dialogue_display.visible_characters=0 #reintialising back
	WaitForTest.start()


func _on_wait_for_test_timeout() -> void:
	test.appear()
