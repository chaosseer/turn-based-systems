class_name ActorStats extends Resource

@export var actor_name : String = "Luno":
	get: return actor_name
	set(value): actor_name = str(value)
@export_enum ("MIND","BODY","SPIRIT") var actor_type: String:
	get: return actor_type
	#set(value): if actor_type.find(value): actor_type = value
@export var actor_class: String = "Gazer":
	get: return actor_class
	set(value): actor_class = value

#NOTE:wish i could make the setters work in the declaration - nvm just use .get("property") duh 
#also any assignment will call set() once i declared it, be careful!
