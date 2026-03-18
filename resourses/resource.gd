extends CharacterBody2D

@export var type_of_block: String = "na"
@export var is_ui: bool

func _physics_process(delta):
	if is_ui == false:
		if not is_on_floor():
			velocity += get_gravity() * delta
		move_and_slide()


func _on_area_2d_area_entered(area):
	if area.is_in_group("player"):
		var current_one = -1
		for resource in global.player_inventory:
			current_one += 1
			if resource != null and resource[0] == type_of_block and resource[1] < 99:
				global.player_inventory[current_one][1] += 1
				queue_free()
				return
		var current_one2 = -1
		for resource in global.player_inventory:
			current_one2 += 1
			if resource == null:
				global.player_inventory[current_one2] = [type_of_block, 1]
				queue_free()
				return
