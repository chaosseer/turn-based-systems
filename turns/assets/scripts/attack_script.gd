class_name Attack extends Node


signal cost_spent
signal damage_hit

@export var attack_stats: AttackStats
@export var target_actor: Actor
@onready var turn_manager: TurnManager

var user : Node
var attacker: String


func _ready() -> void:
	#NOTE: making sure i get the mask to ping the 'spend' signal
	user = get_parent()
	if user is not Actor:
		cost_spent.connect(user._on_spend)
	else:
		cost_spent.connect(user.equip_mask._on_spend)

##Spends the attack's cost from the user's presence, then deals a hit to the target
func execute(target:Actor) -> void:
	#NOTE: could make a battle log outta this
	print("%s costs %s %s" % [attack_stats.attack_name, 
	attack_stats.get("cost"),
	attack_stats.get("attack_resource"),])
	
	cost_spent.emit(self,attack_stats.get("cost"))
	#will have to ensure the spend succeeded before dealing the hit
	deal_hit(target)

##Sends the attack's power to the target actor to take damage
func deal_hit(hit_target:Actor):
	damage_hit.connect(hit_target._on_hit_taken.bind(attack_stats.get("power")))
	damage_hit.emit()
	damage_hit.disconnect(hit_target._on_hit_taken)


func get_attack_owner():
	return get_parent()



func _on_spend_failed():
	print("not enough resource!")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
