class_name SenseFilter
extends Node

const ROOM_LIGHTS := "luz_da_sala"

@export var environment: WorldEnvironment


static func settings_for(kind: Senses.Kind) -> Dictionary:
    return {"dark": not Senses.can_see(kind), "muted": not Senses.can_hear(kind), "speak": Senses.can_speak(kind)}



func apply(player: Player, everyone: Array[Player]) -> void:
    if player == null:
        return
    var s := settings_for(player.kind)
    var luzes := get_tree().get_nodes_in_group(ROOM_LIGHTS)
    for luz in luzes:
        luz.visible = not s["dark"]
    environment.environment.ambient_light_energy = 0.0 if s["dark"] else 1.0
    for p in everyone:
        p.touch.visible = false
    player.touch.visible = s["dark"]
    AudioServer.set_bus_mute(0, s["muted"])
    if not s["speak"]:
        print("não pode falar")
        

    
    