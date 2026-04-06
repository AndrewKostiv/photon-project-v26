extends Control
# DeckCard
signal deleteDeck(deck:Deck)
var deck: Deck
func setData(newDeck:Deck) -> void:
	self.deck = newDeck
	%Title.text = newDeck.title
	%Description.text = newDeck.description

func _on_delete_btn_pressed() -> void:
	deleteDeck.emit(deck)
