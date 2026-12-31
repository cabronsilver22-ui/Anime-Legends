extends CharacterBody3D

@export var move_speed: float = 3.0
@export var max_health: int = 50

var health: int

func _ready() -> void:
    health = max_health

func _physics_process(_delta: float) -> void:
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

func take_damage(amount: int) -> void:
    health -= amount

    if health <= 0:
        queue_free()
