extends CanvasLayer

var player: CharacterBody3D

func _ready() -> void:
    var root = Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(root)

    create_button(root, "ATTACK", Vector2(0.82, 0.78), "sword")
    create_button(root, "MAGIC", Vector2(0.82, 0.62), "magic")
    create_button(root, "DODGE", Vector2(0.68, 0.84), "dodge")
    create_button(root, "JUMP", Vector2(0.94, 0.84), "jump")

func create_button(root: Control, label: String, position_ratio: Vector2, action: String) -> void:
    var button = Button.new()
    button.text = label
    button.anchor_left = position_ratio.x
    button.anchor_top = position_ratio.y
    button.anchor_right = position_ratio.x + 0.12
    button.anchor_bottom = position_ratio.y + 0.10
    button.pressed.connect(_on_button_pressed.bind(action))
    root.add_child(button)

func _on_button_pressed(action: String) -> void:
    match action:
        "sword":
            print("Sword attack!")
        "magic":
            print("Magic attack!")
        "dodge":
            print("Dodge!")
        "jump":
            print("Jump!")
