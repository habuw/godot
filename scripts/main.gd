extends Node2D

@onready var score_label: Label = $CanvasLayer/ScoreLabel

var total_coins := 0
var collected := 0

func _ready() -> void:
	var coins := get_tree().get_nodes_in_group("coins")
	total_coins = coins.size()
	for coin in coins:
		coin.collected.connect(_on_coin_collected)
	_update_label()

func _on_coin_collected() -> void:
	collected += 1
	_update_label()

func _update_label() -> void:
	score_label.text = "Coins: %d / %d" % [collected, total_coins]
