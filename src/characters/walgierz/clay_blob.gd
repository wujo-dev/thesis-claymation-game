class_name ClayBlob
extends Area3D
## Zbierany kawałek plasteliny odnawiający HP bohatera.

signal collected(heal_amount: int)

@export var heal_amount: int = 1

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body is not Walgierz:
		return
	if GameManager.current_hp >= GameManager.max_hp:
		return
		
	GameManager.heal(heal_amount)
	collected.emit(heal_amount)
	queue_free()
