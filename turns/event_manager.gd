class_name EventBus extends Node

signal turn_started
signal turn_ended


func _on_attack_done():
	turn_ended.emit() 
