extends Node

var player_level: int = 1
var player_experience: int = 0
var gold: int = 0

func add_experience(amount: int) -> void:
    player_experience += amount

    while player_experience >= player_level * 100:
        player_experience -= player_level * 100
        player_level += 1

func add_gold(amount: int) -> void:
    gold += amount
