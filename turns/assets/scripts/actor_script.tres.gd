class_name Actor
extends Node


@onready var actor_passive: PassiveEffectComponent = %ActorPassive
@onready var actor_tooltip: Tooltip = %ActorTooltip

@export var actor_stats: ActorStats
@export var actor_attack: Attack
@export var equip_mask: Mask 

func _ready():
	equip_mask = %Mask
	actor_attack = $Attack
	actor_tooltip.load_text(get_actor_info())

func get_actor_info() -> Array:
	return [
		str(actor_stats.get("actor_name")),
		actor_stats.get("actor_type"),
		actor_stats.get("actor_class"),
		#actor_passive.passive_stats.get("passive_name"),
		equip_mask.mask_stats.get("name"),]

##Returns[Actor's attack,Mask's Attack]
func get_attacks() -> Array[Attack]:
	return [actor_attack,equip_mask.mask_attack]

func get_actor_status():
	return equip_mask.get_status()

##Returns an array of Strings with each attack_name 
func get_actor_attack_names() -> Array[String]:
	return [equip_mask.mask_attack.attack_stats.get("attack_name"),
	actor_attack.attack_stats.get("attack_name"),]

func find_attack(attack_name:String) -> Attack:
	if actor_attack.attack_stats.get("attack_name") == attack_name:
		return actor_attack
	elif equip_mask.mask_attack.attack_stats.get("attack_name"):
		return equip_mask.mask_attack
	else: return null
	
##returns a dictionary with {action's name:node}
func get_turn_actions() -> Dictionary:
	var action_names: Array[String] = get_actor_attack_names()
	var actions = {}
	for a in action_names:
		assert(find_attack(a)!=null)
		actions[a] = find_attack(a)
	return actions

func _on_heal_taken(heal:int):
	equip_mask._on_heal(heal)

func _on_hit_taken(damage:int):
	equip_mask._on_hit(damage)
