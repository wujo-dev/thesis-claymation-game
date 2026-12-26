class_name Walgierz
extends CharacterBody3D
## Kontroler bohatera

signal jumped
signal squish_jumped(charge_ratio: float)
signal landed
signal damaged(amount: int)

enum State {
	IDLE,
	MOVE,
	CROUCHING,
	AIRBORNE,
}

@export_group("Movement")
@export var move_speed: float = 6.5
@export var ground_acceleration: float = 45.0
@export var ground_friction: float = 55.0
@export var air_acceleration: float = 28.0
@export var gravity_scale: float = 2.4

@export_group("Jump")
@export var jump_velocity: float = 10.0
@export var coyote_time: float = 0.12

@export_group("Squish jump [S + Space]")
@export var min_squish_jump_velocity: float = 11.5
@export var max_squish_jump_velocity: float = 16.0
@export var max_charge_time: float = 0.55
@export_range(0.0, 1.0) var charge_move_multiplier: float = 0.25

@export_group("Clay deformation")
@export_range(0.35, 0.9) var max_squish_y: float = 0.52
@export_range(1.05, 1.6) var squish_jump_stretch_y: float = 1.35
@export_range(0.5, 0.95) var landing_squish_y: float = 0.72
@export var scale_recovery_speed: float = 14.0

@export_group("HP blob")
@export var clay_blob_scene: PackedScene
@export var blob_spawn_offset: Vector3 = Vector3(0.0, 0.9, 0.0)

var _state: State = State.IDLE
var _charge_time: float = 0.0
var _coyote_timer: float = 0.0
var _was_on_floor: bool = false

@onready var _visuals: Node3D = $Visuals

func _ready() -> void:
	axis_lock_linear_z = true
	axis_lock_angular_x = true
	axis_lock_angular_y = true
	axis_lock_angular_z = true

func _physics_process(delta: float) -> void:
	_update_coyote_timer(delta)
	_apply_gravity(delta)
	
	if GameManager.current_hp > 0:
		_handle_crouch_and_jump(delta)
		_handle_horizontal_movement(delta)
	elif is_on_floor():
		velocity.x = move_toward(velocity.x, 0.0, ground_friction * delta)
	
	velocity.z = 0.0
	move_and_slide()
	global_position.z = 0.0
	
	_handle_landing()
	_update_state()
	_update_visual_deformation(delta)
	_was_on_floor = is_on_floor()

func _unhandled_input(event: InputEvent) -> void:
	if InputMap.has_action("debug_damage") and event.is_action_pressed("debug_damage"):
		take_damage(1)

func take_damage(amount: int, hit_direction_x: float = 0.0) -> void:
	if amount <= 0 or GameManager.current_hp <= 0:
		return
		
	GameManager.apply_damage(amount)
	damaged.emit(amount)
	
	# Jeśli bohater przeżył cios, wypada z niego tyle blobów, ile stracił HP.
	if GameManager.current_hp > 0:
		_spawn_clay_blobs.call_deferred(amount, hit_direction_x)

func _update_coyote_timer(delta: float) -> void:
	if is_on_floor():
		_coyote_timer = coyote_time
	else:
		_coyote_timer = maxf(_coyote_timer - delta, 0.0)

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * gravity_scale * delta

func _handle_crouch_and_jump(delta: float) -> void:
	var holding_crouch: bool = is_on_floor() and Input.is_action_pressed("crouch")
	
	if holding_crouch:
		_state = State.CROUCHING
		_charge_time = minf(_charge_time + delta, max_charge_time)
		
		if Input.is_action_just_pressed("jump"):
			var charge_ratio: float = clampf(_charge_time / max_charge_time, 0.0, 1.0)
			_execute_squish_jump(charge_ratio)
		return
		
	_charge_time = 0.0
	
	if (is_on_floor() or _coyote_timer > 0.0) and Input.is_action_just_pressed("jump"):
		_execute_normal_jump()

func _execute_normal_jump() -> void:
	velocity.y = jump_velocity
	_coyote_timer = 0.0
	_state = State.AIRBORNE
	_visuals.scale = _volume_preserving_scale(1.16)
	jumped.emit()

func _execute_squish_jump(charge_ratio: float) -> void:
	velocity.y = lerpf(min_squish_jump_velocity, max_squish_jump_velocity, charge_ratio)
	_charge_time = 0.0
	_coyote_timer = 0.0
	_state = State.AIRBORNE
	
	var stretch_y: float = lerpf(1.22, squish_jump_stretch_y, charge_ratio)
	_visuals.scale = _volume_preserving_scale(stretch_y)
	squish_jumped.emit(charge_ratio)

func _handle_horizontal_movement(delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	var speed_mult: float = charge_move_multiplier if _state == State.CROUCHING else 1.0
	var target_speed: float = direction * move_speed * speed_mult
	
	if not is_zero_approx(direction):
		var accel: float = ground_acceleration if is_on_floor() else air_acceleration
		velocity.x = move_toward(velocity.x, target_speed, accel * delta)
		_visuals.rotation.y = 0.0 if direction > 0.0 else PI
	elif is_on_floor():
		velocity.x = move_toward(velocity.x, 0.0, ground_friction * delta)

func _handle_landing() -> void:
	if not _was_on_floor and is_on_floor():
		_visuals.scale = _volume_preserving_scale(landing_squish_y)
		landed.emit()

func _update_state() -> void:
	if _state == State.CROUCHING:
		return
		
	if not is_on_floor():
		_state = State.AIRBORNE
	elif absf(velocity.x) > 0.1:
		_state = State.MOVE
	else:
		_state = State.IDLE

func _update_visual_deformation(delta: float) -> void:
	if _state == State.CROUCHING:
		var charge_ratio: float = clampf(_charge_time / max_charge_time, 0.0, 1.0)
		var target_y: float = lerpf(1.0, max_squish_y, charge_ratio)
		_visuals.scale = _visuals.scale.lerp(_volume_preserving_scale(target_y), minf(18.0 * delta, 1.0))
	else:
		_visuals.scale = _visuals.scale.lerp(Vector3.ONE, minf(scale_recovery_speed * delta, 1.0))

func _spawn_clay_blobs(count: int, hit_direction_x: float) -> void:
	if not is_inside_tree() or clay_blob_scene == null:
		return
		
	var level_root: Node = get_parent()
	if level_root == null:
		return
		
	for i: int in range(count):
		var blob: ClayBlob = clay_blob_scene.instantiate() as ClayBlob
		if blob == null:
			continue
			
		level_root.add_child(blob)
		blob.global_position = global_position + blob_spawn_offset
		blob.global_position.z = 0.0
		blob.launch(hit_direction_x)

func _volume_preserving_scale(scale_y: float) -> Vector3:
	var lateral: float = 1.0 / sqrt(maxf(scale_y, 0.1))
	return Vector3(lateral, scale_y, lateral)
