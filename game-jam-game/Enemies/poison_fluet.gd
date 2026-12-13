extends CharacterBody2D

var player: Node2D
var EVIL_wave: PackedScene
var player_in_range: bool
var SPEED = 50.0
var EWaveInstance
var Health = 100
var CanAttack = false

func _ready() -> void:
	Health = randf_range(40, 100)
	$AnimatedSprite2D.play("Normal")
	player = get_tree().get_first_node_in_group("PlayerGroup")
	EVIL_wave = preload("res://Enemies/Attacks/small_shot.tscn")
	await get_tree().create_timer(1).timeout
	CanAttack = true

func _physics_process(delta: float) -> void:
	look_at(player.global_position)
	var direction = (player.global_position - global_position).normalized()
	velocity = direction * SPEED
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player:
		player_in_range = true
		SPEED = 0
		Preformattack()
	pass # Replace with function body.


func Preformattack():
	if CanAttack == true:
		if player_in_range == true:
			CanAttack = false
			$AnimatedSprite2D.play("Attacking")
			EWaveInstance = EVIL_wave.instantiate()
			EWaveInstance.position = Vector2(global_position)
			EWaveInstance.add_to_group("Attacks")
			get_tree().root.call_deferred("add_child", EWaveInstance)
			await get_tree().create_timer(0.5).timeout
		$AnimatedSprite2D.play("Normal")
		await get_tree().create_timer(0.5).timeout
		CanAttack = true
		Preformattack()




func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player:
		player_in_range = false
		SPEED = 100

func TakeDamageE(amount: int):
	Health -= amount
	if (Health <= 0):
		Die()

func Die():
	
	player.Level_Up(1)
	queue_free()
