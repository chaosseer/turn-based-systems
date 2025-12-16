class_name PassiveStats extends Resource

@export var passive_name : String = "name":
	get: return passive_name
	set(value): passive_name = value if value is String else passive_name
@export_multiline var desc : String = "desc"
@export var passive_modifier: int = 0:
	get: return passive_modifier
	set(value): passive_modifier = value if value is int else value
	
