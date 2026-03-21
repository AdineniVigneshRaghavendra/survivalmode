extends Node2D

#blocks
@onready var dirt_block = preload("res://BLOCKS/dirt_block.tscn")
@onready var stone_block = preload("res://BLOCKS/stone_block.tscn")
@onready var bedrock_block = preload("res://BLOCKS/bedrock_block.tscn")
@onready var chest_block = preload("res://BLOCKS/chest_block.tscn")
@onready var torch_block = preload("res://BLOCKS/torch_block.tscn")

#resources
@onready var coal_block = preload("res://BLOCKS/coal_block.tscn")
@onready var iron_block = preload("res://BLOCKS/iron_block.tscn")
@onready var diamond_block = preload("res://BLOCKS/diamond_block.tscn")

#nature
@onready var weeds = preload("res://BLOCKS/plants_block.tscn")
@onready var tree = preload("res://nature/tree.tscn")
@onready var mushroom = preload("res://BLOCKS/mushroom_block.tscn")

var config = ConfigFile.new()
var block_type = ""
var new_block
var nature_age = null


func _ready():
	await global.recover()
	if global.world_map_array == []:
		generate_new_world()
		global.reset_all_inventories()
	else:
		load_saved_world()

func generate_new_world():
	var num = 2020
	#for testing var num = 300
	
	var x_spot = -1280
	var y_spot =  -25.6
	while num > 0:
		num -= 1
		if y_spot == -25.6:
			randomize_nature()
		elif y_spot >=0 and y_spot <=102.4:
			nature_age = null
			new_block = dirt_block.instantiate()
			block_type = "dirt"
		elif y_spot > 76.8 and y_spot < 384:
			await randomize_ore(y_spot)
		elif y_spot > 384:
			nature_age = null
			new_block = bedrock_block.instantiate()
			block_type = "bedrock"
		add_child(new_block)
		new_block.global_position = Vector2(x_spot, y_spot)
		global.world_map_array.append([new_block.global_position, block_type, nature_age])
		x_spot += 25.6
		if x_spot > 1280:
			x_spot = -1280
			y_spot += 25.6

func randomize_nature():
	var rand = randi_range(1, 9)
	if rand <= 2:
		new_block = tree.instantiate()
		block_type = "tree"
		new_block.trees_growth_val = 3
		nature_age = 0
	if rand >= 3 and rand <= 7:
		new_block = weeds.instantiate()
		block_type = "plant"
		nature_age = null
	if rand >= 8:
		new_block = mushroom.instantiate()
		block_type = "mushroom"
		nature_age = null

func  randomize_ore(y_spot: int):
	nature_age = null
	var rand = randi_range(1, 150)
	if rand <= 2:
		if y_spot > 250:
			new_block = 
	
