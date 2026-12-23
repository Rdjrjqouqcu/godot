extends Control
class_name Deck



var card_count: int = 52





func refresh_stack():
	for c in $Cards.get_children():
		c.queue_free()
	for i in range(card_count):
		var inst = Constants.get_card_texture(null)
		inst.offset_transform_position = Vector2(i - card_count + 1, 0)
		$Cards.add_child(inst)


func _ready() -> void:
	$DeckTemplate.visible = false
	refresh_stack()
