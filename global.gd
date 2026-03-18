extends Node

var config = ConfigFile.new()
var world_map_array = []
var saved_hour = 6
var in_game_time = "00:00xx"
var aiming_for_tool = false
var item_in_use = "pickaxe"
var locartion_in_use = 0
var player_inventory
var chests_items = []
var move_item_one = null
var move_item_two = null
var move_now = false
var players_position = Vector2(0, -20)
var gradient_light_value = 1

func create_a_new_world():
	config.set_value("savedData", "world_map_array", [])
	config.set_value("savedData", "saved_hour", 6)
	config.set_value("savedData", "player_inventory", player_inventory)
	config.set_value("savedData", "chests_items", chests_items)
	config.set_value("savedData", "players_position", Vector2(0, -20))
	config.save("res://data/savedData.cfg")
	
func save_current_game():
	config.set_value("savedData", "world_map_array", world_map_array)
	config.set_value("savedData", "saved_hour", 6)
	config.set_value("savedData", "player_inventory", player_inventory)
	config.set_value("savedData", "chests_items", chests_items)
	config.set_value("savedData", "players_position", players_position)
	config.save("res://data/savedData.cfg")
	
@warning_ignore("unused_parameter")
func _process(delta):
	if move_now == true:
		await start_the_move()
		move_now = false
		
func start_the_move():
	var item_one = player_inventory[move_item_one]
	var item_two = player_inventory[move_item_two]
	player_inventory[move_item_one] = item_two 
	player_inventory[move_item_two] = item_one
	move_item_one = null
	move_item_two = null

func recover():
	var data = config.load("res://data/savedData.cfg")
	if data == OK:
		world_map_array = config.get_value("savedData", "world_map_array")
		saved_hour = config.get_value("savedData", "saved_hour")
		player_inventory = config.get_value("savedData", "player_inventory")
		chests_items = config.get_value("savedData","chests_items")
		players_position = config.get_value("savedData","players_position")
	
func reset_all_inventories():
	player_inventory = [["pickaxe", 1],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null]
	chests_items = []
	
func remove_selected_item():
	if move_item_one != null and move_item_two == null:
		if players_position[move_item_one][1] <= 1:
			player_inventory[move_item_one] = null
		else:
			player_inventory[move_item_one][1] -= 1
		move_item_one = null
