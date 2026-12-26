extends Node
## Wszystko do zarządzania rozgrywką. 

signal health_changed(current_hp: int, max_hp: int)
signal restart_points_changed(current_points: int, max_points: int)
signal player_defeated(remaining_points: int)
signal duel_restarted(remaining_points: int)
signal game_over_triggered

@export var max_hp: int = 5
@export var max_restart_points: int = 3
@export var allow_manual_restart_while_alive: bool = true

var current_hp: int = max_hp
var current_restart_points: int = max_restart_points
var is_game_over: bool = false

var _is_reloading: bool = false

func _ready() -> void:
	reset_full_run()

func _unhandled_input(event: InputEvent) -> void:
	if InputMap.has_action("restart") and event.is_action_pressed("restart"):
		trigger_restart()

func apply_damage(amount: int) -> void:
	if amount <= 0 or current_hp <= 0:
		return
		
	current_hp = maxi(current_hp - amount, 0)
	health_changed.emit(current_hp, max_hp)
	
	if current_hp == 0:
		if current_restart_points > 0:
			player_defeated.emit(current_restart_points)
		else:
			is_game_over = true
			game_over_triggered.emit()

func heal(amount: int) -> void:
	if amount <= 0 or current_hp <= 0:
		return
		
	current_hp = mini(current_hp + amount, max_hp)
	health_changed.emit(current_hp, max_hp)

func trigger_restart() -> void:
	if _is_reloading or is_game_over or current_restart_points <= 0:
		return
	if current_hp > 0 and not allow_manual_restart_while_alive:
		return
		
	_is_reloading = true
	current_restart_points -= 1
	current_hp = max_hp
	
	restart_points_changed.emit(current_restart_points, max_restart_points)
	health_changed.emit(current_hp, max_hp)
	duel_restarted.emit(current_restart_points)
	
	_reload_scene.call_deferred()

func reset_full_run() -> void:
	is_game_over = false
	current_hp = max_hp
	current_restart_points = max_restart_points
	health_changed.emit(current_hp, max_hp)
	restart_points_changed.emit(current_restart_points, max_restart_points)

func _reset_stats() -> void:
	is_game_over = false
	current_hp = max_hp
	current_restart_points = max_restart_points
	health_changed.emit(current_hp, max_hp)
	restart_points_changed.emit(current_restart_points, max_restart_points)

func _reload_scene() -> void:
	get_tree().reload_current_scene()
	_is_reloading = false
