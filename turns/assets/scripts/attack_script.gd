class_name Attack extends Node

signal hit_taken
signal cost_spent

@export var attack_stats: AttackStats
@onready var turn_manager: TurnManager
var user : Node
var attacker: String


func _ready() -> void:
	user = get_parent()
	if user is not Actor:
		cost_spent.connect(user._on_spend)
	else:
		cost_spent.connect(user.equip_mask._on_spend)

func execute() -> void:
	print("%s costs %s %s" % 
	[attack_stats.attack_name, 
	attack_stats.get("cost"),
	attack_stats.get("attack_resource"),] )
	cost_spent.emit(self,attack_stats.get("cost"))
	
func get_attack_owner():
	return get_parent()
	
func _on_spend_failed():
	print("not enough resource!")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
