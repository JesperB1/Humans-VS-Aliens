extends Node2D

@export var damage = 5
@export var attack_speed = 0.5

var enemies_in_range = []
var attack_timer: Timer

func _ready():
	attack_timer = Timer.new()
	attack_timer.wait_time = attack_speed
	attack_timer.one_shot = false
	add_child(attack_timer)
	attack_timer.timeout.connect(_on_attack_timer_timeout)

func find_enemy_from_area(area):
	var node = area

	while node != null:
		if node.has_method("take_damage"):
			return node
		node = node.get_parent()

	return null

func _on_area_2d_area_entered(area):
	var enemy = find_enemy_from_area(area)

	if enemy == null:
		print("Could not find enemy")
		return

	print("Enemy found:", enemy.name)

	if enemy not in enemies_in_range:
		enemies_in_range.append(enemy)

	if attack_timer.is_stopped():
		attack_timer.start()

func _on_area_2d_area_exited(area):
	var enemy = find_enemy_from_area(area)

	if enemy != null:
		enemies_in_range.erase(enemy)

	if enemies_in_range.size() == 0:
		attack_timer.stop()

func _on_attack_timer_timeout():
	enemies_in_range = enemies_in_range.filter(func(enemy):
		return is_instance_valid(enemy)
	)

	if enemies_in_range.size() == 0:
		attack_timer.stop()
		return

	var enemy = enemies_in_range[0]

	print("Damaging:", enemy.name)
	enemy.take_damage(damage)
