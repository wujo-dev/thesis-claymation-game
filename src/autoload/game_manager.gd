extends Node
## Wszystko do zarządzania rozgrywką. 

signal health_changed(current_hp: int, max_hp: int)
signal restart_points_changed(current_points: int, max_points: int)
signal duel_restarted(remaining_points: int)
signal game_over_triggered

@export var max_hp: int = 5
@export var max_restart_points: int = 3

var current_hp: int = max_hp
var current_restart_points: int = max_restart_points


func _ready() -> void:
	reset_full_run()


func apply_damage(amount: int) -> void:
	if amount <= 0 or current_hp <= 0:
		return

	current_hp = maxi(current_hp - amount, 0)
	health_changed.emit(current_hp, max_hp)

	if current_hp == 0:
		_handle_player_defeat()


func heal(amount: int) -> void:
	if amount <= 0 or current_hp <= 0:
		return

	current_hp = mini(current_hp + amount, max_hp)
	health_changed.emit(current_hp, max_hp)


func reset_full_run() -> void:
	current_hp = max_hp
	current_restart_points = max_restart_points
	health_changed.emit(current_hp, max_hp)
	restart_points_changed.emit(current_restart_points, max_restart_points)


func _handle_player_defeat() -> void:
	if current_restart_points > 0:
		current_restart_points -= 1
		restart_points_changed.emit(current_restart_points, max_restart_points)
		current_hp = max_hp
		health_changed.emit(current_hp, max_hp)
		duel_restarted.emit(current_restart_points)
		# Później w tym miejscu można wstrzymać restart na krótką planszę napisową.
		get_tree().call_deferred("reload_current_scene")
	else:
		game_over_triggered.emit()
