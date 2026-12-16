class_name Player
extends CharacterBody3D


@export var kind: Senses.Kind = Senses.Kind.BLIND

const SPEED := 4.0
const RUN_SPEED := 6.0
const MOUSE_SENS := 0.003
const GRAVITY := 9.8

var active: bool = false
var _outlined: Interactable = null

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera
@onready var touch: OmniLight3D = $Touch
@onready var aim: RayCast3D = $Head/Camera/Aim

static func wish_direction(input: Vector2, yaw: float) -> Vector3:
	var dir := Vector3(input.x, 0, input.y)
	dir = dir.rotated(Vector3.UP, yaw)
	return dir


func set_active(on: bool) -> void:
	active = on
	camera.current = on


func aimed() -> Interactable:
	if aim.is_colliding() and aim.get_collider() is Interactable:
		return aim.get_collider()
	return null



func update_outline(target: Interactable) -> void:
	if target == _outlined:
		return
	if _outlined != null:
		_outlined.set_outlined(false)
	if target != null:
		target.set_outlined(true)
	_outlined = target




func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if active:
		var input_dir := Input.get_vector("mover_esquerda", "mover_direita", "mover_frente", "mover_tras")
		var dir := wish_direction(input_dir, rotation.y)
		var speed := SPEED
		if Input.is_action_pressed("desenhar") and aim.get_collider() is GlassBoard:
			aim.get_collider().draw_at(aim.get_collision_point(), aim.get_collision_normal())
		if Input.is_action_just_released("desenhar") and aim.get_collider() is GlassBoard:
			aim.get_collider().lift()
		if not Senses.can_see(kind):
			update_outline(aimed())
		else:
			update_outline(null)
		if Input.is_action_pressed("correr"):
			speed = RUN_SPEED
		velocity.x = dir.x * speed
		velocity.z = dir.z * speed
	else:
		velocity.x = 0
		velocity.z = 0
		update_outline(null)
	move_and_slide()


func _unhandled_input(event: InputEvent) -> void:
	if not active:
		return
	if event is InputEventMouseButton:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("soltar_mouse"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotation.y -= event.relative.x * MOUSE_SENS
		head.rotation.x -= event.relative.y * MOUSE_SENS
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-80), deg_to_rad(80))
	if event.is_action_pressed("interagir"):
		var target := aimed()
		if target != null:
			target.interact(self)
		

