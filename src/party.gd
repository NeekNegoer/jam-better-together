class_name Party
extends Node


signal active_changed(player: Player)

var players: Array[Player] = []
var index: int = 0


func setup(list: Array[Player]) -> void:
    players = list
    index = 0
    _apply()


func active() -> Player:
    if players.is_empty():
        return null
    return players[index]


func switch_next() -> void:
    if players.is_empty():
        return
    index = (index + 1) % players.size()
    _apply()


func _apply() -> void:
    for i in players.size():
        players[i].set_active(i == index)
    active_changed.emit(active())


func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("trocar"):
        switch_next()