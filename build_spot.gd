extends Node2D

var has_tower = false

var tower_ar = preload("res://Tower_AR.tscn")
var tower_knife = preload("res://Tower_Knife.tscn")

var ar_cost = 1
var knife_cost = 1

func _ready():
	$Menu.visible = false
	$Menu.position = Vector2(0, -80)

func _on_area_2d_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		if has_tower:
			return
		$Menu.visible = true

func _on_ar_area_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		place_tower(tower_ar, ar_cost)

func _on_knife_area_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		place_tower(tower_knife, knife_cost)

func place_tower(scene, cost):
	if has_tower:
		return

	var main = get_tree().current_scene

	if not main.spend_money(cost):
		$Menu.visible = false
		return

	var tower = scene.instantiate()
	tower.global_position = global_position
	get_tree().current_scene.add_child(tower)

	has_tower = true
	$Menu.visible = false
