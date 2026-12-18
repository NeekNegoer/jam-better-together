class_name Interactable
extends StaticBody3D

signal used(by: Player)

@export var label: String = "Object"
@export var mesh: MeshInstance3D
@export var refuse_text: String = ""

const OUTLINE: Material = preload("res://materials/outline.tres")


func can_use(by: Player) -> bool:
    return true


func interact(by: Player) -> bool:
    if not can_use(by):
        if refuse_text != "":
            Game.say(refuse_text)
        return false
    emit_signal("used", by)
    _on_used(by)
    return true


func _on_used(by: Player) -> void: pass


func set_outlined(outlined: bool) -> void:
    if outlined:
        mesh.material_overlay = OUTLINE
    else:
        mesh.material_overlay = null