extends CharacterBody3D

@export var move_speed: float = 6.0
@export var jump_force: float = 5.0
@export var gravity: float = 15.0

var health: int = 100

func _ready() -> void:
    add_to_group("player")

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_force

    var input_dir := Input.get_vector(
        "move_left", "move_right",
        "move_forward", "move_back"
    )

    var direction := Vector3(input_dir.x, 0, input_dir.y)
    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    move_and_slide()

func take_damage(amount: int) -> void:
    health -= amount
    if health <= 0:
        queue_free()
