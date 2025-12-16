class_name PassiveEffectComponent extends Node 
#stores and applies a passive effect to an actor or an item

@export var passive_stats: PassiveStats
@export var passive_target: Node
@onready var passive_tooltip: Tooltip = %PassiveTooltip

func _on_ready():
	print(passive_stats.modifier)
	print(self.get_parent())
	prepare_tooltip()
	
func apply_passive() -> void:
	print(passive_stats.modifier)
	
func prepare_tooltip():
	passive_tooltip.load_text([passive_stats.get("name"),passive_stats.get("modifier")])
	passive_tooltip.set_visible(false)
	
func _on_something_happened():
	apply_passive()
