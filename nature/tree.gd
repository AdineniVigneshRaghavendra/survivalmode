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
			
