class_name TurnManager extends Node

var action_queue:Array[Node]
var turn_count : int = 0

func _ready():
	get_actors()
	return
	
func get_actors():
	for A in get_parent().get_children():
		if A is Actor:
			action_queue.append(A)
			
func run_turn() -> void:
	var current_actor: Actor = action_queue[0]
	var current_name = current_actor.actor_stats.get("actor_name")
	print(current_name,"'s turn")
	#o que acontece aqui eu preciso controlar de outro jeito
	current_actor.actor_attack.execute()
	print("Turn over\n")
	action_queue.append(action_queue.pop_front())
		
func _on_button_pressed():
	if action_queue.is_empty(): get_actors()
	run_turn()

func _on_attack_echo(attack_name) -> void:
	print("used ",attack_name)
