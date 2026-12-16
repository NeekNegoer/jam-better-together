class_name GlassBoard
extends StaticBody3D

const MIN_GAP := 0.02

var _last := Vector3.INF
var _dot_mesh: SphereMesh
var _dot_mat: StandardMaterial3D


func _ready() -> void:
	_dot_mesh = SphereMesh.new()
	_dot_mesh.radius = 0.012
	_dot_mesh.height = 0.024
	_dot_mat = StandardMaterial3D.new()
	_dot_mat.albedo_color = Color.BLACK


func draw_at(point: Vector3, normal: Vector3) -> void:
	if _last == Vector3.INF:
		_add_dot(point, normal)
		_last = point
		return
	var dist := point.distance_to(_last)
	if dist < MIN_GAP:
		return
	var steps := int(dist / MIN_GAP)
	for i in range(1, steps + 1):
		_add_dot(_last.lerp(point, float(i) / steps), normal)
	_last = point


func _add_dot(pos: Vector3, normal: Vector3) -> void:
	var dot := MeshInstance3D.new()
	dot.mesh = _dot_mesh
	dot.material_override = _dot_mat
	$Dots.add_child(dot)
	dot.global_position = pos + normal * 0.01


func lift() -> void:
	_last = Vector3.INF


func dot_count() -> int:
	return $Dots.get_child_count()	