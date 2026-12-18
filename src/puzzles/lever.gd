class_name Lever
extends Interactable

@export var color_name := ""

func _on_used(_by: Player) -> void:
    if 1 in Game.solved_list:
        Game.say("Nothing happens...")
    if 2 in Game.solved_list:
        Game.say("Already pulled...")
    if color_name == Game.target_color:
        Game.solve(2)
        Game.say("Click! The correct lever was pulled!")
    else:
        var s: float = Game.mistake()
        Game.say("Click! The wrong lever was pulled! -%d seconds" % s)

    