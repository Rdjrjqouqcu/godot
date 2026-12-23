@tool
extends Control
class_name Deck

@export var card_count: int = 52

@export_tool_button("refresh") var refresh = refresh_stack




func refresh_stack():
	for c in $Cards.get_children():
		c.queue_free()
	for i in range(card_count):
		var inst = Constants.get_card_texture(null)
		inst.offset_transform_position = Vector2(i - card_count, 0)
		$Cards.add_child(inst)


func _ready() -> void:
	$DeckTemplate.visible = false
	refresh_stack()
