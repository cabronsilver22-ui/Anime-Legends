
extends CharacterBody3D

@export var move_speed: float = 6.0
@export var jump_force: float = 5.0
@export var gravity: float = 15.0
@export var dodge_speed: float = 13.0

var health: int = 100
var mobile_direction: Vector2 = Vector2.ZERO
var last_direction: Vector3 = Vector3.FORWARD
var dodge_time: float = 0.0

@onready var combat = get_node_or_null("Combat")

func _ready():
    add_to_group("player")

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        jump()

    var keyboard = Input.get_vector(
        "move_left", "move_right",
        "move_forward", "move_back"
    )

    var input_dir = keyboard if keyboard.length() > 0.1 else mobile_direction
    var direction = Vector3(input_dir.x, 0, input_dir.y)

    if direction.length() > 0.1:
        last_direction = direction.normalized()

    if dodge_time > 0:
        dodge_time -= delta
        velocity.x = last_direction.x * dodge_speed
        velocity.z = last_direction.z * dodge_speed
    else:
        velocity.x = direction.x * move_speed
        velocity.z = direction.z * move_speed

    move_and_slide()

func jump():
    if is_on_floor():
        velocity.y = jump_force

func dodge():
    if dodge_time <= 0:
        dodge_time = 0.22

func sword_attack():
    if combat:
        combat.sword_attack_nearest(self)

func magic_attack():
    if combat:
        combat.magic_attack_nearest(self)

func take_damage(amount):
    health = max(0, health - amount)
    if health <= 0:
        queue_free()
