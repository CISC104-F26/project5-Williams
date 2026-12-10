extends Area3D


@export var ball_to_respawn: RigidBody3D
@export var spawn_point: Marker3D

# Call this from your XRController3D RayCast3D script on "trigger_click"
func press_button() -> void:
	respawn_ball()
	if not ball_to_respawn or not spawn_point:
		print("ERROR: Inspector slots are empty!")
		return
	
	ball_to_respawn.sleeping = false
	ball_to_respawn.linear_velocity = Vector3.ZERO
	ball_to_respawn.angular_velocity = Vector3.ZERO
	ball_to_respawn.global_position = spawn_point.global_position
	print("SUCCESS: Ball teleported!")

# Optional: Also triggers if a controller/hand Area3D physically pokes the button
func _on_area_entered(_area: Area3D) -> void:
	respawn_ball()

func respawn_ball() -> void:
	if not ball_to_respawn or not spawn_point:
		return
	
	# Stop all current momentum so the ball doesn't fly off on spawn
	ball_to_respawn.linear_velocity = Vector3.ZERO
	ball_to_respawn.angular_velocity = Vector3.ZERO
	
	# Move the ball back to the spawn point
	ball_to_respawn.global_transform = spawn_point.global_transform


func _on_mouse_entered() -> void:
	pass # Replace with function body.extends Node3D # Change to StaticBody3D, MeshInstance3D, etc. to match your button's root node

@export var ball_scene: PackedScene


var _can_press: bool = true

func _on_area_3d_area_entered(area: Area3D) -> void:
	if not _can_press or not area.is_in_group("vr_hand"):
		return
	
	_can_press = false
	_spawn_ball()
	
	# Short cooldown so one hand press doesn't spawn multiple balls
	await get_tree().create_timer(0.5).timeout
	_can_press = true

func _spawn_ball() -> void:
	if ball_scene == null or spawn_point == null:
		return
	var ball := ball_scene.instantiate()
	get_tree().current_scene.add_child(ball)
	ball.global_position = spawn_point.global_position
