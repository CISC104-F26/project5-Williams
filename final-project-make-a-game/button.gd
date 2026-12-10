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
