class_name MaskStats extends Resource



@export var name:= "maskname":
	get: return name
	set(value): name = value if value is String else name
	
@export_enum ("MIND","BODY","SPIRIT") var type: String:
	get: return type

@export var desc: String = "maskdescription"

@export var max_integrity: int = 13:
	get: return max_integrity
	set(value):  if value is int: max_integrity = value
@export var max_presence: int = 13:
	get: return max_presence
	set(value): if value is int: max_presence = value
