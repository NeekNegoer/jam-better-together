extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = true
	await get_tree().create_timer(10.0).timeout
	if not visible:
		return
	$Continue.visible = true
	var tw := create_tween().set_loops()
	tw.tween_property($Continue, "modulate:a", 0.2, 0.6)
	tw.tween_property($Continue, "modulate:a", 1.0, 0.6)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		visible = false
		get_tree().paused = false
		Game.say("Click to lock the mouse and start playing!")
		get_viewport().set_input_as_handled()