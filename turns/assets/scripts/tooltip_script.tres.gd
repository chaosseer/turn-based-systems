class_name Tooltip extends Node

#region Receiving nodes to manipulate
@onready var v_box: VBoxContainer = %VBoxContainer
@onready var labels: Array[Node] = v_box.get_children()

var iterate:Dictionary[Node,String]
#endregion

##Loads every string in the order they were sent
func load_text(texts) -> void:
	var i:int = 0
	if (texts.size() > labels.size()):
		build_labels(texts)
	for label in labels:
		iterate[label]=str(texts[i])
		i+=1
	for key in iterate:
		key.text = iterate[key]

##Builds and initializes labels the tooltip doesn't already have.
func build_labels(texts):
	while labels.size()<texts.size():
		v_box.add_child((Label.new()))
		labels = v_box.get_children()

##Changes a chosen label's text(lambda?)
func update_label(label_change,text):
		labels[label_change] = text
		


func _ready():
	self.visible=false

#region mouseover 
func _on_area_2d_mouse_exited() -> void:
	self.visible = false
		
func _on_area_2d_mouse_entered() -> void:
	self.visible = true
	
#endregion
