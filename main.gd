extends Node2D

@onready var path = $Path2D
@onready var spawn_timer = $SpawnTimer

var enemy_scene = preload("res://Enemy.tscn")

var money = 100
var player_health = 10

var enemies_to_spawn = 10
var enemies_spawned = 0

func _ready():
	spawn_timer.stop()
	enemies_spawned = 0

	if spawn_timer.timeout.is_connected(spawn_enemy):
		spawn_timer.timeout.disconnect(spawn_enemy)

	spawn_timer.timeout.connect(spawn_enemy)
	spawn_timer.start()

	update_ui()

func spawn_enemy():
	if enemies_spawned >= enemies_to_spawn:
		spawn_timer.stop()
		return

	var enemy = enemy_scene.instantiate()
	path.add_child(enemy)

	enemies_spawned += 1
	print("Enemy spawned:", enemies_spawned)

	if enemies_spawned >= enemies_to_spawn:
		spawn_timer.stop()
		print("Final enemy spawned, timer stopped")

func spend_money(amount):
	if money >= amount:
		money -= amount
		update_ui()
		return true

	print("Not enough money")
	return false

func gain_money(amount):
	money += amount
	update_ui()

func enemy_reached_end():
	player_health -= 1
	print("Enemy reached end. Health:", player_health)
	update_ui()

	if player_health <= 0:
		print("GAME OVER")

func update_ui():
	if has_node("UI/MoneyLabel"):
		$UI/MoneyLabel.text = "Money: " + str(money)

	if has_node("UI/HealthLabel"):
		$UI/HealthLabel.text = "Health: " + str(player_health)
