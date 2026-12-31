
extends CharacterBody3D

@export var move_speed = 2.5
@export var max_health = 60
@export var gravity = 15.0

var health = 60

func _ready():
    health = max_health
    add_to_group("enemies")

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var players = get_tree().get_nodes_in_group("player")

    if players.is_empty():
        return

    var player = players[0]
    var direction = player.global_position - global_position
    direction.y = 0

    if direction.length() > 1.5:
        direction = direction.normalized()
        velocity.x = direction.x * move_speed
        velocity.z = direction.z * move_speed
    else:
        velocity.x = 0
        velocity.z = 0

    move_and_slide()

func take_damage(amount):
    health = max(0, health - amount)

    if health <= 0:
        queue_free()
