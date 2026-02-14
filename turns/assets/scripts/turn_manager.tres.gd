class_name TurnManager extends Node

var action_queue:Array[Node]
var turn_count : int = 0

signal turn_started
signal turn_ended

@onready var turn_menu: PanelContainer = $TurnMenu

func _ready():
	get_actors()
	return


func get_actors():
	for A in get_parent().get_children():
		if A is Actor:
			action_queue.append(A)


func run_turn() -> void:
	start_turn()
	await turn_menu.action_chosen
	end_turn()
	print("--Turn ended--\n")
	run_turn()


func start_turn():
	var current_actor: Actor = action_queue[0]
	var current_name = current_actor.actor_stats.get("actor_name")
	turn_started.connect(turn_menu._on_turn_started.bind(current_actor))
	turn_started.emit()
	print(current_name,"'s turn")


func end_turn():
	turn_started.disconnect(turn_menu._on_turn_started)
	action_queue.append(action_queue.pop_front())
	turn_ended.emit()
	turn_count += 1


func _on_button_pressed(b:Button):
	if action_queue.is_empty(): get_actors()
	b.visible = false
	run_turn()


func _on_turn_menu_action_chosen(action:Node) -> void:
	action.execute(action_queue[1])
