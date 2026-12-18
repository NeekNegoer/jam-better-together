class_name Plate
extends Area3D

func has_player() -> bool:
    for b in  get_overlapping_bodies():
        if b is Player:
            return true
    return false