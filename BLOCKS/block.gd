extends Sprite2D

var is_grass_top = true
var timer_up_to_make = false
@export var block_health: float = 0;
@export var lower_block_health: float = 0
var health: float = 0
@export var type_of_block: String = "na"

#resources
@onready var dirt_resource = preload("res://resourses/dirt_resource.tscn")
@onready var stone_resource = preload("res://resourses/stone_resource.tscn")
@onready var coal_resource = preload("res://resourses/coal_resource.tscn")
@onready var iron_resource = preload("res://resourses/iron_resource.tscn")
@onready var diamond_resource = preload("res://resourses/diamond_resource.tscn")
@onready var seed_resource = preload("res://resourses/seed_resource.tscn")
@onready var mushroom_resource = preload("res://resourses/mushroom_resource.tscn")
@onready var torch_resource = preload("res://resourses/torch_resource.tscn")
@onready var chests_resource = preload("res://resourses/chests_resource.tscn")
@onready var wood_resource = preload("res://resourses/wood_resource.tscn")

func _on_area_2d_above_dirt_area_entered(area):
	if area.is_in_group("block") and type_of_block == "dirt":
		$dirt.visible = true
		$grass.visible = false
		is_grass_top = false
	if area.is_in_group("plant") and type_of_block == "dirt":
		$dirt.visible = false
		$grass.visible = true
		is_grass_top = true



func _on_area_2d_above_dirt_area_exited(area):
	if area.is_in_group("block") and type_of_block == "dirt":
		$dirt.visible = false
		$grass.visible = true
		is_grass_top = true
		
	


func _on_area_2d_area_entered(area):
	if area.is_in_group("hitting"):
		if global.item_in_use == "shovel" and type_of_block == "dirt":
			health = lower_block_health
		elif global.item_in_use == "axe" and type_of_block == "chest":
			health = lower_block_health
		elif global.item_in_use == "pickaxe" and type_of_block == "stone":
			health = lower_block_health
		else:
			health = block_health
		$TimerGettingHit.wait_time = health
		$TimerGettingHit.start()
		if area.is_in_group("none"):
			$TimerGettingHit.stop()
			$TimerGettingHit.wait_time = block_health
			


func _on_timer_getting_hit_timeout():
	if type_of_block == "bedrock":
		var current_one = -1
		for block in global.world_map_array:
			current_one += 1
			if block[0] == global_position:
				global.world_map_array.remove_at(current_one)
		var new_resource
		if type_of_block == "true":
			var i = 1
			while i < 3:
				new_resource = wood_resource.instantiate()
				add_sibling(new_resource)
				new_resource.global_position = global_position
				i += 1
			queue_free()
		if type_of_block == "dirt":
			new_resource == dirt_resource.instantiate()
		if type_of_block == "stone":
			new_resource == stone_resource.instantiate()
		if type_of_block == "coal":
			new_resource == coal_resource.instantiate()
		if type_of_block == "iron":
			new_resource == iron_resource.instantiate()
		if type_of_block == "diamond":
			new_resource == diamond_resource.instantiate()
		if type_of_block == "plant":
			new_resource == seed_resource.instantiate()
		if type_of_block == "mushroom":
			new_resource == mushroom_resource.instantiate()
		if type_of_block == "torch":
			new_resource == torch_resource.instantiate()
		if type_of_block == "chests":
			removed_saved_chest()
			new_resource == chests_resource
		add_sibling(new_resource)
		new_resource.global_position = global_position
		queue_free()

func removed_saved_chest():
	var current_one = -1
	for chests in global.chests_items:
		current_one += 1
		if chests[0] == global_position:
			global.chests_items.remove_at(current_one)
			return


func _on_area_2d_area_exited(area):
	if area.is_in_group("none"):
		$TimerGettingHit.stop()
		$TimerGettingHit.wait_time = block_health

@warning_ignore("unused_parameter")
func _process(delta):
	if type_of_block == "dirt":
		$Area2DAboveDirt.add_to_group("above_dirt")
		
