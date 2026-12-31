
extends Node

@export var sword_damage = 25
@export var magic_damage = 40
@export var sword_range = 3.0
@export var magic_range = 8.0

func sword_attack_nearest(player):
    damage_nearest(player, sword_damage, sword_range)

func magic_attack_nearest(player):
    damage_nearest(player, magic_damage, magic_range)

func damage_nearest(player, damage, attack_range):
    var nearest = null
    var nearest_distance = attack_range

    for enemy in get_tree().get_nodes_in_group("enemies"):
        if not is_instance_valid(enemy):
            continue

        var distance = player.global_position.distance_to(
            enemy.global_position
        )

        if distance <= nearest_distance:
            nearest_distance = distance
            nearest = enemy

    if nearest and nearest.has_method("take_damage"):
        nearest.take_damage(damage)
