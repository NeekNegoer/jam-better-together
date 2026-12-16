class_name Radio
extends Interactable

@export var digits: Array[AudioStream]
@export var intro: AudioStream

var playing := false


func can_use(by: Player) -> bool:
    if not Senses.can_hear(by.kind):
        return true
    return false


func _on_used(_by: Player) -> void:
    if playing:
       return
    playing = true
    Game.heard_code = true
    Game.say("Playing...")
    _play_code()


func _play_code() -> void:
    while not 1 in Game.solved_list:
        $Voice.stream = intro
        $Voice.play()
        await $Voice.finished
        await get_tree().create_timer(0.6).timeout
        for n in Game.code.split("-"):
            $Voice.stream = digits[int(n)]
            $Voice.play()
            await $Voice.finished
            await get_tree().create_timer(0.4).timeout
        await get_tree().create_timer(3.0).timeout
    playing = false
    