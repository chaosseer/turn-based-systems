extends Sprite2D
class_name MenuCursor

@export var y_offset : float = position.y
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_button_mouse_entered(button) -> void:
	position.y = button.position.y + y_offset
