extends Node

@export var sword_damage: int = 25
@export var magic_damage: int = 40

func sword_attack(enemy: Node) -> void:
    if enemy.has_method("take_damage"):
        enemy.take_damage(sword_damage)

func magic_attack(enemy: Node) -> void:
    if enemy.has_method("take_damage"):
        enemy.take_damage(magic_damage)
