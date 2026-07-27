extends AnimatedSprite2D

@onready var area:Area2D=$Area2DInitial
@onready var FoodPosition:Marker2D=$"../Pan/FoodPosition"
@onready var collision: CollisionShape2D = $Area2DInitial/CollisionShape2D
@onready var new_collision:CollisionShape2D=$Area2DInitial/CollisionShape2Dnew

var dragging:bool=false
var drag_offset=Vector2.ZERO
var entered:bool=false
var entered_safe:bool=false
var animation_done:bool=false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_collision.disabled=true
	collision.disabled=false
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and entered:
		if event.button_index==MOUSE_BUTTON_LEFT and !event.pressed and entered==true and !animation_done:
			play()

func _process(_delta: float) -> void:
	if dragging:
		global_position=get_global_mouse_position()+drag_offset
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)==false:
			dragging=false
			if entered==false and entered_safe==false:
				get_tree().reload_current_scene()
			elif entered_safe:
				pass
			else:
				global_position=FoodPosition.global_position
				collision.disabled=true

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index==MOUSE_BUTTON_LEFT and event.pressed:
			dragging=true
			drag_offset = global_position - get_global_mouse_position()


func _on_area_2d_area_shape_entered(_area_rid: RID, area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if area.is_in_group("stay"):
		entered_safe=true
	else:
		entered=true
		
func _on_animation_finished() -> void:
	collision.disabled=true
	new_collision.disabled=false
	animation_done=true


func _on_area_2d_initial_area_shape_exited(_area_rid: RID, _area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	entered=false
	entered_safe=false
	
