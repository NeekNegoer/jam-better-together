class_name Senses
extends RefCounted

enum Kind { BLIND, DEAF, MUTE }


static func can_hear(kind: Kind) -> bool:
    return kind != Kind.DEAF


static func can_speak(kind: Kind) -> bool:
    return kind != Kind.MUTE


static func can_see(kind: Kind) -> bool:
    return kind != Kind.BLIND


static func label(kind: Kind) -> String:
    match kind:
        Kind.BLIND:
            return "Blind"
        Kind.DEAF:
            return "Deaf"
        Kind.MUTE:
            return "Mute"
    return "?"