class_name Mask
extends Node
@onready var mask_tooltip: Tooltip = %MaskTooltip
@export var mask_stats: MaskStats 
@onready var mask_attack: Attack = $MaskAttack

@export var integrity : int = 0:
	set(value): 
		if value < 0: 
			integrity = 0
			mask_broken.emit()
		elif value > mask_stats.max_integrity:
			integrity = mask_stats.max_integrity
		else: 
			integrity = value
		
			
@export var presence : int = 0:
	set(value):
		if value < 0:
			spend_failed.emit()
		elif value > mask_stats.max_presence:
			presence = mask_stats.max_presence
		else:
			presence = value
		
@export var is_equipped : bool = true
@export var is_whole : bool = true

signal mask_broken
signal spend_failed

func _on_mask_broken():
	is_whole = false

func _on_spend(attack: Attack, cost:int):
	if not spend_failed.is_connected(attack._on_spend_failed):
		spend_failed.connect(attack._on_spend_failed)
	presence -= cost
	print("%s presence left"%[presence,])
	
	#mask_tooltip.update()

func get_owner_name():
	return get_parent().actor_stats.get("actor_name")

func _on_hit(dmg:int):
	if dmg<=integrity:
		integrity -= dmg
		print(dmg," dmg taken, %d left", integrity)
	else:
		print("mask broken")
		is_whole= false
		mask_broken.emit()


func get_resources() -> Array[String]:
	return [str("HP: ",integrity,"/",mask_stats.get("max_integrity")),
	str("MP: ",presence,"/",mask_stats.get("max_presence")),]


func _process(_delta) -> void:
	pass


func get_mask_info() -> Array[String]:
	return[mask_stats.get("name"),
		mask_stats.get("type"),
		mask_stats.get("desc"),]


func build_tooltip():
	var info : Array
	info = get_resources()
	info.append_array(get_mask_info())
	mask_tooltip.load_text(info)


func _ready():
	integrity = mask_stats.max_integrity
	presence = mask_stats.max_presence
	build_tooltip()
	mask_tooltip.visible=false
	
