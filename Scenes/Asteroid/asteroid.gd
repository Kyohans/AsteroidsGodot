extends CharacterBody2D

@export var health: float = 5.0
@export var attack: float = 1.0

var player_ref: Player

var rotation_speed: float
var move_speed: float

func _ready() -> void:
	rotation_speed = (1 if randi_range(-1, 1) == 1 else -1) * randf_range(0.25, 1.5)
	move_speed = randf_range(30.0, 75.0)
	
func take_damage(damage: float):
	health -= damage
	
	if health <= 0.0:
		queue_free()

func _process(delta: float) -> void:
	rotation = rotation + rotation_speed * delta
	
func _physics_process(delta: float) -> void:
	if player_ref == null:
		return
	
	var direction = global_position.direction_to(player_ref.global_position)
	velocity = direction * move_speed * delta
	move_and_slide()

func _on_found_player(player: Player) -> void:
	player_ref = player
	
func _on_lost_player() -> void:
	player_ref = null
	
