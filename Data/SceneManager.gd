extends Node

const DECKS_MENU = preload("res://Pages/decks menu/decks_menu.tscn")
const DECK_CARD = preload("res://Pages/decks menu/deck card/Deck Card.tscn")

func nextScene(newScene:PackedScene):
	get_tree().change_scene_to_packed(newScene)
