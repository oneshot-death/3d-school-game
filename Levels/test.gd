extends Control

@onready var PaperAppear: AnimationPlayer=$PaperAppear

func appear() -> void:
	visible=true
	PaperAppear.play("paper_move")
	
func _ready() -> void:
	PaperAppear.play("paper_move")
	
