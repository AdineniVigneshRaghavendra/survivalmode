extends Sprite2D


var trees_growth_val = 0
var timer_up_to_block = false
@export var block_health: int = 0
@export var type_of_block: String = "na"
@onready var wood_resource = preload("res://resourses/wood_resource.tscn")

@warning_ignore("unused_parameter")
func _process(delta):
	for value in global.world_map_array:
		if value != null and value[0] == global_position and value[1] == "tree" and value[2] < 24:
			$treeL1.visible = true
			$treeL2.visible = false
			$treeL3.visible = false
			$Area2D.position = Vector2(0, 0)
			$Area2D.scale = Vector2(1, 1)
			trees_growth_val = value[2]
		elif value != null and value[0] == global_position and value[1] == "tree" and (value[2] >= 24 and value[2] < 48):
			$treeL1.visible = false
			$treeL2.visible = true
			$treeL3.visible = false
			$Area2D.position = Vector2(0, -62.775)
			$Area2D.scale = Vector2(1, 1.96)
			trees_growth_val = value[2]
		elif value != null and value[0] == global_position and value[1] == "tree" and value[2] >= 48:
			$treeL1.visible = false
			$treeL2.visible = false
			$treeL3.visible = true
			$Area2D.position = Vector2(0, -126.935)
			$Area2D.scale = Vector2(1, 2.94)
			trees_growth_val = value[2]


func _on_area_2d_area_entered(area):
	if area.is_in_group("hitting"):
		$TimerGettingHit.start()
	if area.is_in_group("none"):
		$TimerGettingHit.stop()
		$TimerGettingHit.wait_time = block_health


func _on_area_2d_area_exited(area):
	if area.is_in_group("hitting"):
		$TimerGettingHit.stop()
		$TimerGettingHit.wait_time = block_health
	if area.is_in_group("none"):
		$TimerGettingHit.stop()
		$TimerGettingHit.wait_time = block_health


func _on_timer_getting_hit_timeout():
	if type_of_block != "bedrock":
		var current_one = -1
		for block in global.world_map_array:
			current_one += 1
			if block[0] == global_position:
				global.world_map_array.remove_at(current_one)
		var new_resource
		if type_of_block == "tree":
			var i = 1
			while i < 3:
				new_resource = wood_resource.instantiate()
				add_sibling(new_resource)
				new_resource.global_position = global_position + Vector2(0, (i * .5))
				i += 1
			queue_free()
