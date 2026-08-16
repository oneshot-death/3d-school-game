extends CanvasLayer

var dialogue={}
var display:bool=true

@onready var cooldown:Timer=$Timer
@onready var dialogue_display:RichTextLabel=$TextureRect/RichTextLabel
@onready var line_cooldown:Timer=$LineTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var file=FileAccess.open("res://Dialogues/dialogue.json",FileAccess.READ)
	dialogue=JSON.parse_string(file.get_as_text())
	show_dialogue()

func show_dialogue() -> void:
	for line in dialogue["professor"]:
		line_cooldown.start()
		await  line_cooldown.timeout
		var updating_line:String=""
		for char in line:
			updating_line=updating_line+char
			dialogue_display.text=updating_line
			
			cooldown.start()
			await cooldown.timeout
