extends Control
class_name CardStack

@export_range(0, 6, 1) var stack_position: int

var hidden_cards = []
var revealed_cards = []


func reset_stack(initial_cards: Array) -> void:
	for c in $Cards.get_children():
		c.queue_free()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$StackTemplate.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
