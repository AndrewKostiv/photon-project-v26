extends Control

@onready var decks_box: FlowContainer = %DecksBox
@onready var line_edit: LineEdit = $Control/LineEdit
@onready var add_deck: Button = $Control/AddDeck

func _ready() -> void:
	displayCards()

func displayCards() -> void:
	clearCards()
	for deck in Data.decks: addCard(deck)

func addCard(deck:Deck) -> void:
	var deckCard := SceneManager.DECK_CARD.instantiate()
	deckCard.setData(deck)
	deckCard.connect("deleteDeck", on_delete_deck)
	decks_box.add_child(deckCard)

func clearCards() -> void: 
	for deck in decks_box.get_children(): deck.queue_free()

func _on_add_deck_pressed() -> void:
	var newDeck = Deck.new(line_edit.text)
	Data.decks.append(newDeck)
	addCard(newDeck)

func on_delete_deck(deck:Deck):
	Data.decks.erase(deck)
	displayCards()
	
