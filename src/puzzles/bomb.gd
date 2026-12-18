extends Node3D


func _process(delta: float) -> void:
	Game.tick(delta)
	$Display.text = Game.format_time(Game.time_left)
	 # if Game.time_left <= 30.0:
		
