@tool
extends Control
class_name Deck

@export var card_count: int = 52

@export_tool_button("refresh") var refresh = refresh_stack


func refresh_stack():
	for c in $Cards.get_children():
		c.queue_free()
	for i in range(card_count):
		var inst = TextureRect.new()
		inst.custom_minimum_size = $DeckTemplate.custom_minimum_size
		inst.custom_maximum_size = $DeckTemplate.custom_maximum_size
		inst.expand_mode = $DeckTemplate.expand_mode
		inst.texture = $DeckTemplate.texture
		inst.offset_transform_enabled = true
		inst.offset_transform_position = Vector2(i - card_count, 0)
		$Cards.add_child(inst)


func _ready() -> void:
	$DeckTemplate.visible = false
	refresh_stack()
