class_name Note
extends Interactable


func can_use(by: Player) -> bool:
    return Senses.can_see(by.kind)


func _on_used(by: Player) -> void:
    Game.say("The note says: pull the " + Game.target_color + " lever")
