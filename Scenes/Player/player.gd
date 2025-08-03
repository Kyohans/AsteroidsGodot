class_name Player
extends CharacterBody2D

signal attract_object(player: Player)
signal deter_object

const SPEED: float = 180.0
const ACCEL: float = 300.0
const FRICTION: float = 0.0
const TURN_SPEED: float = 24.0

@onready var bullet_interval: Timer = %BulletInterval
@onready var guns: Node = %Guns

func shoot_bullet() -> void:
	const LEFT_BULLET: PackedScene = preload("res://Scenes/Player/bullet/bullet.tscn")
	const RIGHT_BULLET: PackedScene = preload("res://Scenes/Player/bullet/bullet.tscn")
	var right: Bullet = LEFT_BULLET.instantiate()
	var left: Bullet = RIGHT_BULLET.instantiate()
	var left_gun: Marker2D = guns.get_child(0)
	var right_gun: Marker2D = guns.get_child(1)
	left.global_position = left_gun.global_position
	right.global_position = right_gun.global_position
	left.global_rotation = left_gun.global_rotation
	right.global_rotation = right_gun.global_rotation
	left_gun.add_child(left)
	right_gun.add_child(right)
	
	bullet_interval.start()

func _physics_process(delta: float) -> void:
	var mouse_pos: Vector2 = get_global_mouse_position()
	var to_mouse := (mouse_pos - global_position)
	var direction := to_mouse.normalized()
	rotation = lerp_angle(rotation, (mouse_pos - global_position).angle() + deg_to_rad(90), TURN_SPEED * delta)
	
	var input: Vector2 = Vector2(
		Input.get_action_strength("player_move_right") - Input.get_action_strength("player_move_left"),
		Input.get_action_strength("player_move_down") - Input.get_action_strength("player_move_up")).normalized()
	
	#if !input:
		#move_and_slide()
		#return
	
	var forward_velocity_weight: float = 1.0 - exp( -SPEED * delta)
	var forward_velocity : Variant = lerp(velocity, transform.y * input.y * SPEED, forward_velocity_weight)
	
	var perpendicular := Vector2(-direction.y, direction.x)
	var rotation_velocity_weight: float = 1.0 - exp( -(SPEED) * delta)
	var rotation_velocity: Variant = lerp(velocity, input.x * perpendicular * SPEED, rotation_velocity_weight)
	
	velocity = forward_velocity + rotation_velocity
	
	move_and_slide()
	
	if Input.is_action_pressed("player_action_shoot") and bullet_interval.is_stopped():
		shoot_bullet()
		

func _on_gravity_pull_body_entered(_body: Node2D) -> void:
	attract_object.emit(self)


func _on_gravity_pull_body_exited(_body: Node2D) -> void:
	deter_object.emit()
