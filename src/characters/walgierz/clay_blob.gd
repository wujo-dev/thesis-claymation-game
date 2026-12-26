class_name ClayBlob
extends CharacterBody3D
## Zbierany kawałek plasteliny odnawiający HP bohatera.
## Docelowo będzie wypadać z bohatera po otrzymaniu obrażeń.

signal collected(heal_amount: int)

@export var heal_amount: int = 1
@export var min_launch_x: float = 2.8
@export var max_launch_x: float = 5.2
@export var min_launch_y: float = 5.5
@export var max_launch_y: float = 8.0
@export var gravity_scale: float = 2.0
@export var ground_friction: float = 18.0
@export var pickup_delay: float = 0.45

var _pickup_timer: float = 0.0
var _was_on_floor: bool = false

@onready var _visuals: Node3D = $Visuals
@onready var _pickup_area: Area3D = $PickupArea

func _ready() -> void:
	axis_lock_linear_z = true
	axis_lock_angular_x = true
	axis_lock_angular_y = true
	axis_lock_angular_z = true
	
	_pickup_timer = pickup_delay
	_pickup_area.monitoring = false
	_pickup_area.body_entered.connect(_on_pickup_area_body_entered)

func _physics_process(delta: float) -> void:
	if _pickup_timer > 0.0:
		_pickup_timer -= delta
		if _pickup_timer <= 0.0:
			_pickup_area.monitoring = true
			
	if not is_on_floor():
		velocity += get_gravity() * gravity_scale * delta
	else:
		velocity.x = move_toward(velocity.x, 0.0, ground_friction * delta)
		
	velocity.z = 0.0
	move_and_slide()
	global_position.z = 0.0
	
	if not _was_on_floor and is_on_floor():
		_visuals.scale = Vector3(1.3, 0.6, 1.3)
	else:
		_visuals.scale = _visuals.scale.lerp(Vector3.ONE, minf(12.0 * delta, 1.0))
		
	_was_on_floor = is_on_floor()

func _on_body_entered(body: Node3D) -> void:
	if body is not Walgierz:
		return
	if GameManager.current_hp >= GameManager.max_hp:
		return
		
	GameManager.heal(heal_amount)
	collected.emit(heal_amount)
	queue_free()

func launch(preferred_direction_x: float = 0.0) -> void:
	var dir_x: float = signf(preferred_direction_x)
	if is_zero_approx(dir_x):
		dir_x = -1.0 if randf() < 0.5 else 1.0
		
	velocity.x = dir_x * randf_range(min_launch_x, max_launch_x)
	velocity.y = randf_range(min_launch_y, max_launch_y)
	velocity.z = 0.0

func _on_pickup_area_body_entered(body: Node3D) -> void:
	if body is not Walgierz:
		return
	if GameManager.current_hp <= 0 or GameManager.current_hp >= GameManager.max_hp:
		return
	
	GameManager.heal(heal_amount)
	collected.emit(heal_amount)
	queue_free()
