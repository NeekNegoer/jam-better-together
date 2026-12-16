class_name Intercom
extends Interactable

var typing := false
var typed := ""


func can_use(by: Player) -> bool:
    if Senses.can_speak(by.kind):
        return true
    return false


static func format_typed(t: String) -> String:
    var casas = []
    for i in 4:
        if i < t.length():
            casas.append(t[i])
        else:
            casas.append("_")
    return "-".join(casas)


func _on_used(_by: Player) -> void:
    if typing:
        typing = false
        Game.say("")
        return
    if 1 in Game.solved_list:
        Game.say("This has already been solved...")
        return
    typing = true
    typed = ""
    Game.say("Code: " + format_typed(typed))


func _unhandled_input(event: InputEvent) -> void:
    if not typing:
        return
    if not (event is InputEventKey and event.pressed and not event.echo):
        return
    if event.keycode == KEY_BACKSPACE:
        typed = typed.substr(0, typed.length() - 1)
        Game.say("Code: " + format_typed(typed))
        get_viewport().set_input_as_handled()
        return
    if event.keycode >= KEY_0 and event.keycode <= KEY_9:
        typed += str(event.keycode - KEY_0)
        Game.say("Code: " + format_typed(typed))
        get_viewport().set_input_as_handled()
        if typed.length() == 4:
            typing = false
            if typed == Game.code.replace("-", ""):
                Game.solve(1)
                Game.say("Correct!")
            else:
                var s: float = Game.mistake()
                Game.say("Wrong Code! -%d seconds" % s)


        
