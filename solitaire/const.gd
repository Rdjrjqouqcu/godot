@tool
extends Object
class_name Constants

enum Suit {
	SPADE,
	HEART,
	DIAMOND,
	CLUB,
}
enum Number {
	EMPTY = -1,
	ACE,
	TWO,
	THREE,
	FOUR,
	FIVE,
	SIX,
	SEVEN,
	EIGHT,
	NINE,
	TEN,
	JACK,
	QUEEN,
	KING,
}

class CardType:
	var suit: Suit
	var value: Number
	static func init(val: Number, sui: Suit):
		var c = CardType.new()
		c.suit = sui
		c.value = val
		return c
	func is_red() -> bool:
		return suit == Suit.HEART or suit == Suit.DIAMOND
	func is_black() -> bool:
		return not is_red()
	func can_stack(card: CardType) -> bool:
		if card == null:
			return value == Number.KING
		if card.is_red() == is_red():
			return false
		return value + 1 == card.value
	func can_ace(ace_card: CardType) -> bool:
		if suit != ace_card.suit:
			return false
		return ace_card.value + 1 == value

static func new_deck() -> Array[CardType]:
	var val: Array[CardType] = []
	for i in range(13):
		val.append(CardType.init(i as Number, Suit.SPADE))
		val.append(CardType.init(i as Number, Suit.HEART))
		val.append(CardType.init(i as Number, Suit.DIAMOND))
		val.append(CardType.init(i as Number, Suit.CLUB))
	val.shuffle()
	return val


static var CARD_TEXTURES: Dictionary[CardType, Texture2D] = {
	CardType.init(Number.ACE, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_1.png"),
	CardType.init(Number.TWO, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_2.png"),
	CardType.init(Number.THREE, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_3.png"),
	CardType.init(Number.FOUR, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_4.png"),
	CardType.init(Number.FIVE, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_5.png"),
	CardType.init(Number.SIX, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_6.png"),
	CardType.init(Number.SEVEN, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_7.png"),
	CardType.init(Number.EIGHT, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_8.png"),
	CardType.init(Number.NINE, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_9.png"),
	CardType.init(Number.TEN, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_10.png"),
	CardType.init(Number.JACK, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_11.png"),
	CardType.init(Number.QUEEN, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_12.png"),
	CardType.init(Number.KING, Suit.SPADE): load("res://assets/card_game_gfx/cards/card_spade_13.png"),
	CardType.init(Number.ACE, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_1.png"),
	CardType.init(Number.TWO, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_2.png"),
	CardType.init(Number.THREE, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_3.png"),
	CardType.init(Number.FOUR, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_4.png"),
	CardType.init(Number.FIVE, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_5.png"),
	CardType.init(Number.SIX, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_6.png"),
	CardType.init(Number.SEVEN, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_7.png"),
	CardType.init(Number.EIGHT, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_8.png"),
	CardType.init(Number.NINE, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_9.png"),
	CardType.init(Number.TEN, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_10.png"),
	CardType.init(Number.JACK, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_11.png"),
	CardType.init(Number.QUEEN, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_12.png"),
	CardType.init(Number.KING, Suit.HEART): load("res://assets/card_game_gfx/cards/card_heart_13.png"),
	CardType.init(Number.ACE, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_1.png"),
	CardType.init(Number.TWO, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_2.png"),
	CardType.init(Number.THREE, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_3.png"),
	CardType.init(Number.FOUR, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_4.png"),
	CardType.init(Number.FIVE, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_5.png"),
	CardType.init(Number.SIX, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_6.png"),
	CardType.init(Number.SEVEN, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_7.png"),
	CardType.init(Number.EIGHT, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_8.png"),
	CardType.init(Number.NINE, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_9.png"),
	CardType.init(Number.TEN, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_10.png"),
	CardType.init(Number.JACK, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_11.png"),
	CardType.init(Number.QUEEN, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_12.png"),
	CardType.init(Number.KING, Suit.DIAMOND): load("res://assets/card_game_gfx/cards/card_diamond_13.png"),
	CardType.init(Number.ACE, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_1.png"),
	CardType.init(Number.TWO, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_2.png"),
	CardType.init(Number.THREE, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_3.png"),
	CardType.init(Number.FOUR, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_4.png"),
	CardType.init(Number.FIVE, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_5.png"),
	CardType.init(Number.SIX, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_6.png"),
	CardType.init(Number.SEVEN, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_7.png"),
	CardType.init(Number.EIGHT, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_8.png"),
	CardType.init(Number.NINE, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_9.png"),
	CardType.init(Number.TEN, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_10.png"),
	CardType.init(Number.JACK, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_11.png"),
	CardType.init(Number.QUEEN, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_12.png"),
	CardType.init(Number.KING, Suit.CLUB): load("res://assets/card_game_gfx/cards/card_clubs_13.png"),
}
static var CARD_BACK: Texture2D = load("res://assets/card_game_gfx/cards/card_backs/blue_back_suits_dark.png")
static var CARD_PLACEHOLDER: Texture2D = load("res://assets/card_game_gfx/cards/card_backs/black_back_plain.png")
static func get_card_texture(card: CardType) -> TextureRect:
	var inst = TextureRect.new()
	inst.custom_minimum_size = Vector2(80, 108)
	inst.custom_maximum_size = Vector2(80, 108)
	inst.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	if card == null:
		inst.texture = CARD_BACK
	else:
		inst.texture = CARD_TEXTURES.get(card, CARD_PLACEHOLDER)
	inst.offset_transform_enabled = true
	inst.offset_transform_position = Vector2(0, 0)
	return inst
