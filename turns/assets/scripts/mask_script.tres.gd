class_name Mask
extends Node

@onready var mask_tooltip: Tooltip = %MaskTooltip
@export var mask_stats: MaskStats 
@onready var mask_attack: Attack = $MaskAttack
@onready var pres_label: Label = %PresLabel
@onready var int_label: Label = %IntLabel

@export var is_equipped : bool = true
@export var is_whole : bool = true

#region 'hp'/'mp'
@export var integrity : int = 0:
	set(value): 
		if value < 0: 
			integrity = 0
			mask_broken.emit()
		elif value > mask_stats.max_integrity:
			integrity = mask_stats.max_integrity
		else: 
			integrity = value
		integrity_changed.emit()
		
			
@export var presence : int = 0:
	set(value):
		if value < 0:
			spend_failed.emit()
		elif value > mask_stats.max_presence:
			presence = mask_stats.max_presence
			presence_changed.emit()	
		else:
			presence = value
			presence_changed.emit()	
#endregion

#region Signals
#for tooltip purposes(maybe battle?)
signal integrity_changed
signal presence_changed
#for battle purposes
signal mask_broken
signal spend_failed
#endregion


func get_resources() -> Array[String]:
	return [str("HP: ",integrity,"/",mask_stats.get("max_integrity")),
	str("MP: ",presence,"/",mask_stats.get("max_presence")),]

func get_owner_name():
	return get_parent().actor_stats.get("actor_name")

func get_mask_info() -> Array[String]:
	return[mask_stats.get("name"),
		mask_stats.get("type"),
		mask_stats.get("desc"),]

func build_tooltip():
	var info : Array
	info = get_resources()
	info.append_array(get_mask_info())
	mask_tooltip.load_text(info)

func _process(_delta) -> void:
	pass

func _ready():
	integrity = mask_stats.max_integrity
	presence = mask_stats.max_presence
	build_tooltip()
	mask_tooltip.visible=false
	
func _on_mask_broken():
	print("mask broke")
	is_whole = false

func _on_spend(attack: Attack, cost:int):
	if not spend_failed.is_connected(attack._on_spend_failed):
		spend_failed.connect(attack._on_spend_failed)
	presence -= cost
	#mask_tooltip.update()

func _on_presence_changed(): 
	print("%s presence left"%[presence,])
	if pres_label != null:
		pres_label.text = "Presence: %d / %d"%[presence,mask_stats.max_presence]

func _on_integrity_changed():
	print("%s integrity left"%[integrity,])
	if int_label != null:
		int_label.text = "Integrity: %d / %d"%[integrity,mask_stats.max_integrity]
	

func _on_hit(damage):
	integrity -= damage
	
func _on_spend_failed():
	print("Not enough presence!")
