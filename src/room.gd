extends Node3D

@onready var party: Party = $Party
@onready var filter: SenseFilter = $SenseFilter
@onready var who: Label = $Hud/Who
@onready var prompt: Label = $Hud/Prompt
var everyone: Array[Player] = []


func _ready() -> void:
	for p in $Players.get_children():
		if p is Player:
			everyone.append(p)
	party.active_changed.connect(_on_active_changed)
	party.setup(everyone)


func _process(_delta: float) -> void:
	var p := party.active()
	if p == null:
		return
	var t := p.aimed()
	if t != null:
		prompt.text =  "[E] usar " + t.label
	else:
		prompt.text = ""


func _on_active_changed(p: Player) -> void:
	if p == null:
		return
	filter.apply(p, everyone)
	who.text = "Você é " + Senses.label(p.kind)

