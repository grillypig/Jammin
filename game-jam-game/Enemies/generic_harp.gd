extends CharacterBody2D

var player: Node2D
var EVIL_wave: PackedScene
var player_in_range: bool
var EWaveInstance
var Health = 50
var CanAttack = false


func _ready() -> void:
	$AnimatedSprite2D.play("Normal")
	player = get_tree().get_first_node_in_group("PlayerGroup")
	EVIL_wave = preload("res://Enemies/Attacks/note.tscn")
	await get_tree().create_timer(1).timeout
	CanAttack = true
	Preformattack()

func TakeDamageE(amount: int):
	Health -= amount
	print(Health)
	if (Health <= 0):
		Die()


func Die():
	
	player.Level_Up(1)
	queue_free()




func Preformattack():
	if CanAttack == true:
		CanAttack = false
		for i in range(6):
			$AnimatedSprite2D.play("Attacking")
			EWaveInstance = EVIL_wave.instantiate()
			var PosX = randf_range(self.global_position.x - 28, self.global_position.x + 36)
			var PosY = randf_range(self.global_position.y - 35, self.global_position.y + 36)
			EWaveInstance.position = Vector2(PosX, PosY)
			EWaveInstance.add_to_group("Attacks")
			get_tree().root.call_deferred("add_child", EWaveInstance)
	$AnimatedSprite2D.play("Normal")
	await get_tree().create_timer(4).timeout
	CanAttack = true
	Preformattack()
