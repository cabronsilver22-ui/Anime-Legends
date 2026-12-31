
extends CanvasLayer

var player = null
var directions = {}

func _ready():
    var root = Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(root)

    make_button(root, "UP", Vector2(0.13, 0.70), "forward", true)
    make_button(root, "DOWN", Vector2(0.13, 0.91), "back", true)
    make_button(root, "LEFT", Vector2(0.055, 0.805), "left", true)
    make_button(root, "RIGHT", Vector2(0.205, 0.805), "right", true)

    make_button(root, "MAGIC", Vector2(0.84, 0.61), "magic")
    make_button(root, "ATTACK", Vector2(0.84, 0.77), "sword")
    make_button(root, "DODGE", Vector2(0.70, 0.88), "dodge")
    make_button(root, "JUMP", Vector2(0.96, 0.88), "jump")

func _process(_delta):
    if not is_instance_valid(player):
        var players = get_tree().get_nodes_in_group("player")
        if not players.is_empty():
            player = players[0]

    if is_instance_valid(player):
        var x = float(directions.get("right", false)) - float(directions.get("left", false))
        var y = float(directions.get("back", false)) - float(directions.get("forward", false))
        player.mobile_direction = Vector2(x, y).normalized()

func make_button(root, label, anchor, action, movement = false):
    var button = Button.new()
    button.text = label
    button.anchor_left = anchor.x
    button.anchor_right = anchor.x
    button.anchor_top = anchor.y
    button.anchor_bottom = anchor.y
    button.offset_left = -42
    button.offset_right = 42
    button.offset_top = -30
    button.offset_bottom = 30
    root.add_child(button)

    if movement:
        directions[action] = false
        button.button_down.connect(set_direction.bind(action, true))
        button.button_up.connect(set_direction.bind(action, false))
    else:
        button.pressed.connect(press_action.bind(action))

func set_direction(action, pressed):
    directions[action] = pressed

func press_action(action):
    if not is_instance_valid(player):
        return

    match action:
        "sword":
            player.sword_attack()
        "magic":
            player.magic_attack()
        "dodge":
            player.dodge()
        "jump":
            player.jump()
