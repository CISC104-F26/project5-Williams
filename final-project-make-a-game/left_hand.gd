extends XRController3D

@onready var pointer_ray: RayCast3D = $RayCast3D

func _ready() -> void:
	button_pressed.connect(_on_button_pressed)

func _on_button_pressed(action_name: String) -> void:
	if action_name == "trigger_touch" or action_name == "trigger_click":
		# Force the raycast to calculate hits at this exact moment
		pointer_ray.force_raycast_update()
		
		if pointer_ray.is_colliding():
			var hit_object = pointer_ray.get_collider()
			print("Hit: ", hit_object.name)
			if hit_object and hit_object.has_method("press_button"):
				hit_object.press_button()
		else:
			print("ERROR: Raycast is not hitting anything!")
