class_name Actor
extends Node


@onready var actor_passive: PassiveEffectComponent = %ActorPassive
@onready var actor_tooltip: Tooltip = %ActorTooltip
@export var actor_stats: ActorStats
@export var equip_mask: Mask 
@export var actor_attack: Attack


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


func get_actor_status():
	return equip_mask.get_status()

##Returns an array of Strings with each attack_name 
func get_actor_attacks() -> Array[String]:
	return [equip_mask.mask_attack.attack_stats.get("attack_name"),
	actor_attack.attack_stats.get("attack_name"),]

func get_turn_actions() -> Array[String]:
	var actions : Array[String] = get_actor_attacks()
	print(actions)
	actions.append("Guard")
	return actions
