extends Control

@onready var PaperAppear: AnimationPlayer=$PaperAppear

func appear() -> void:
	visible=true
	PaperAppear.play("paper_move")
	
