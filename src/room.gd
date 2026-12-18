extends Node3D

@onready var party: Party = $Party
@onready var filter: SenseFilter = $SenseFilter
@onready var who: Label = $Hud/Who
@onready var prompt: Label = $Hud/Prompt
@onready var message: Label = $Hud/Message

var everyone: Array[Player] = []


func _ready() -> void:
	for p in $Players.get_children():
		if p is Player:
			everyone.append(p)
	party.active_changed.connect(_on_active_changed)
	party.setup(everyone)
	Game.reset()
	Game.message.connect(_on_message)
	Game.solved.connect(_on_solved)
	Game.exploded.connect(_on_exploded)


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


func _on_message(text: String) -> void:
	message.text = text
	await get_tree().create_timer(3.0).timeout
	if message.text == text:
		message.text = ""


func _on_solved(n: int) -> void:
	var light := get_node("Progress/L%d" % n)
	light.material.albedo_color = Color.GREEN


func _on_exploded() -> void:
	$Hud/End.text = "BOOOOM!"
	$Hud/End.visible = true
	await get_tree().create_timer(3.0).timeout
	get_tree().reload_current_scene()
	