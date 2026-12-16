class_name Radio
extends Interactable

@export var digits: Array[AudioStream]

var playing := false


func can_use(by: Player) -> bool:
    return Senses.can_hear(by.kind)


func _on_used(by: Player) -> void:
    if playing:
       return
    elif 
    else:
        for n in Game.code.split("_"):
            $Voice.stream = digits[int(n) - 1]
            $Voice.play()
            await $Voice.finished
            await get_tree().create_timer(0.4).timeout
            playing = false