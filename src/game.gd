extends Node

signal message(text: String)
signal solved(n: int)
signal exploded
signal escaped

const COLORS := ["azul", "vermelha", "verde"]
const START_TIME := 300.0

var code := ""
var target_color := ""
var heard_code := false
var solved_list: Array[int] = []
var time_left := START_TIME
var over := false
var mistakes := 0

func reset() -> void:
    heard_code = false
    solved_list.clear()
    time_left = START_TIME
    mistakes = 0
    over = false
    var a := randi_range(0, 9)
    var b := randi_range(0, 9)
    var c := randi_range(0, 9)
    var d := randi_range(0, 9)
    code = str(a) + "-" + str(b) + "-" + str(c) + "-" + str(d)
    target_color = COLORS.pick_random()

func say(text: String) -> void:
    emit_signal("message", text)


func solve(n: int) -> void:
    if n in solved_list:
        return
    solved_list.append(n)
    emit_signal("solved", n)


func all_solved() -> bool:
    if  solved_list.size() >= 3:
        return true
    return false


func penalty(seconds: float) -> void:
    time_left -= seconds


func tick(delta: float) -> void:
    if over:
        return
    time_left -= delta
    if time_left <= 0.0:
        time_left = 0.0
        over = true
        emit_signal("exploded")


func escape() -> void:
    if over:
        return
    over = true
    emit_signal("escaped")



func format_time(t: float) -> String:
    var m := int(t) / 60
    var s := int(t) % 60
    return "%d:%02d" % [m, s]


func mistake() -> float:
    var s := minf(30.0, 10.0 + 5.0 * mistakes)
    penalty(s)
    mistakes += 1
    return s