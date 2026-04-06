extends Node
class_name Deck

var title:String = "title"
var description:String = "description"
var cards:Array[Card] = []

func _init(newTitle: String = "title", newDescription: String = "description", newCards:Array[Card] = []) -> void:
	self.title = "title" if newTitle == "" else newTitle
	self.description = newDescription
	self.cards = newCards
