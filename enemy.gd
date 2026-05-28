extends PathFollow2D

@export var speed = 100
@export var max_health = 30
@export var reward = 10

var health = 30
var is_dead = false

func _ready():
	health = max_health
	update_health_label()

func _process(delta):
	progress += speed * delta

	if progress_ratio >= 0.99:
		get_tree().current_scene.enemy_reached_end()
		queue_free()

func take_damage(amount):
	if is_dead:
		return

	health -= amount
	update_health_label()
	flash_damage()

	if health <= 0:
		is_dead = true
		get_tree().current_scene.gain_money(reward)
		queue_free()

func update_health_label():
	if has_node("HealthLabel"):
		$HealthLabel.text = str(health)

func flash_damage():
	if has_node("Sprite2D"):
		$Sprite2D.modulate = Color(1, 0.3, 0.3)
		await get_tree().create_timer(0.1).timeout

		if not is_dead and has_node("Sprite2D"):
			$Sprite2D.modulate = Color(1, 1, 1)
