extends PanelContainer
var actions : Dictionary = {}
@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var buttons: Array[Node] = v_box_container.get_children()
@onready var menu_cursor: MenuCursor = %MenuCursor
signal action_chosen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible=false
	pass # Replace with function body.


func _on_turn_started(current_actor:Actor):
	var i:int = 0
	self.visible=true
	menu_cursor.visible = true
	actions = current_actor.get_turn_actions()
	if actions.size() <= buttons.size():
		for action in actions:
			buttons[i].text = action
			buttons[i].visible = true
			i+=1


func _on_turn_ended():
	actions.clear()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_turn_menu_button_pressed(button:Button) -> void:
	action_chosen.emit(actions[button.text])
