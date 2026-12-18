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
	Game.escaped.connect(_on_escaped)


func _process(_delta: float) -> void:
	var p := party.active()
	if p == null:
		return
	var t := p.aimed()
	if t != null:
		prompt.text =  "[E] use " + t.label
	else:
		prompt.text = ""
	if 1 in Game.solved_list and 2 in Game.solved_list and not 3 in Game.solved_list:
		if $Plates.get_children().all(func(pl): return pl.has_player()):
			Game.solve(3)


func _on_active_changed(p: Player) -> void:
	if p == null:
		return
	filter.apply(p, everyone)
	who.text = "You are " + Senses.label(p.kind)


func _on_message(text: String) -> void:
	message.text = text
	await get_tree().create_timer(3.0).timeout
	if message.text == text:
		message.text = ""


func _on_solved(n: int) -> void:
	var light := get_node("Progress/L%d" % n)
	light.material.albedo_color = Color.GREEN
	if n == 2:
		Game.say("Three plates appear on the floor! Stand on them to escape!")
		$Plates.visible = true
	if Game.all_solved():
		Game.say("Congratulations! You solved the puzzle!")
		Game.escape()


func _on_exploded() -> void:
	$Hud/End.text = "BOOOOM!"
	$Hud/End.visible = true
	await get_tree().create_timer(3.0).timeout
	get_tree().reload_current_scene()


func _on_escaped() -> void:
	var tw := create_tween().set_parallel(true)
	for g in $Glasses.get_children():
		tw.tween_property(g, "position:y", -1.6, 2.0)
	$Hud/End.text = "You escaped, together!"
	$Hud/End.visible = true
