extends TextureRect
## Shows only random blob-shaped parts of the splatter, like a misprint.
## A new random pattern is picked each time the scene loads.

const MISPRINT_SHADER := preload("res://UI/MCQ/misprint.gdshader")

# page number -> noise seed. Filled in as pages are first shown.
var _page_seeds: Dictionary = {}

## Fraction of the paper area where the splatter shows (approximate). 0.7 = ~70%.
@export_range(0.0, 1.0, 0.01) var coverage: float = 0.7:
	set(value):
		coverage = value
		_set_param("coverage", value)

## Opacity of the visible ink. 1.0 = fully opaque, 0.6 = slightly see-through.
@export_range(0.0, 1.0, 0.01) var visibility: float = 1.0:
	set(value):
		visibility = value
		_set_param("visibility", value)

## Blob size. Higher = more, smaller blobs.
@export_range(0.5, 10.0, 0.1) var blob_scale: float = 3.0:
	set(value):
		blob_scale = value
		_set_param("blob_scale", value)


func _ready() -> void:
	var mat := ShaderMaterial.new()
	mat.shader = MISPRINT_SHADER
	material = mat
	show_page(0)
	_set_param("coverage", coverage)
	_set_param("visibility", visibility)
	_set_param("blob_scale", blob_scale)
	_update_aspect()
	resized.connect(_update_aspect)


## Shows the misprint for the given page. Each page gets its own random
## pattern the first time it's shown, and keeps it for the rest of this
## scene load (like a real printed sheet).
func show_page(page: int) -> void:
	if not _page_seeds.has(page):
		_page_seeds[page] = Vector2(randf_range(0.0, 1000.0), randf_range(0.0, 1000.0))
	_set_param("seed", _page_seeds[page])


func _update_aspect() -> void:
	if size.y > 0.0:
		_set_param("aspect", size.x / size.y)


func _set_param(param: String, value: Variant) -> void:
	if material is ShaderMaterial:
		(material as ShaderMaterial).set_shader_parameter(param, value)
