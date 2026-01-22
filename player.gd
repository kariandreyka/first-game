extends CharacterBody2D

signal health_depleted
signal level_uped(new_level: int)

const DEFAULT_EXP := 100.0
const EXP_MULTIPLIER := 1.5
@onready var GUN_SCENE = preload("res://gun.tscn")

var level := 1
var health := 100.0

func _ready():
	%LevelTextNode.text = 'Level %d' % level
	%ExperienceBar.value = 0.0
	%ExperienceBar.max_value = get_experience_for_next_level()
	add_gun(GUN_SCENE)

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * 400.0
	move_and_slide()
	
	if velocity.length() > 0.0:
		%HappyBoo.play_walk_animation()
	else:
		%HappyBoo.play_idle_animation()

	const DAMAGE_RATE = 5.0
	var overlapping_boddies = %HurtBox.get_overlapping_bodies()
	if overlapping_boddies.size() > 0:
		health -= DAMAGE_RATE * overlapping_boddies.size() * delta
		set_healthbar_value(health)
		# %HappyBoo.play_hurt_animation()
		if health <= 0.0:
			health_depleted.emit()

func set_healthbar_value(value: float) -> void:
	%ProgressBar.value = value

func level_up() -> void:
	level += 1
	health = 100
	level_uped.emit(level)
	%LevelTextNode.text = 'Level %d' % level
	%ExperienceBar.max_value = get_experience_for_next_level()
	%ExperienceBar.value = 0.0
	set_healthbar_value(health)
	add_gun(GUN_SCENE)


func get_experience_for_next_level() -> float:
	return DEFAULT_EXP * pow(EXP_MULTIPLIER, level - 1)

func heal(amount: float) -> void:
	health += amount
	if health > 100.0:
		health = 100.0
	
	set_healthbar_value(health)

func _on_mob_destroyed(exp_gain: float) -> void:
	var exp_needed = get_experience_for_next_level()
	var current_exp = %ExperienceBar.value + exp_gain
	if current_exp >= exp_needed:
		current_exp -= exp_needed
		level_up()
	%ExperienceBar.value = current_exp

func add_gun(gun_scene: PackedScene) -> void:
	var new_gun = gun_scene.instantiate()
	add_child(new_gun)
	new_gun.position = Vector2.RIGHT.rotated(randf() * 2 * PI) * 100.0 - Vector2(0.0, 30.0)
