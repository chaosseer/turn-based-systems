class_name AttackStats extends Resource

##Every attack gets a fancy name.
@export var attack_name: String = "attack_name":
	get: return attack_name
##The number of targets affected by the attack.
@export_enum('SINGLE:1','PAIR:2','TRIO:3') var attack_target='SINGLE':
	get:return attack_target
##The resource that will be spent when using the attack; not having enough disables the attack.
@export_enum('LIFE:1','MANA:2') var attack_resource = 'MANA':
	get:return attack_resource

	
@export var power: int = 13:
	get:return power
@export var cost: int = 5:
	get:return cost
##Returns an array with an attack's data
func get_info()->Array:
	return [attack_name,
	power,
	cost,
	attack_resource,
	attack_target,
	]
