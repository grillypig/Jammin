extends CharacterBody2D
var damage_amount = 50
var speed = 300
var direction
var Life = 0.5
var player: Node2D
var Peirce = 0


func _ready() -> void:
	player = get_tree().get_first_node_in_group("PlayerGroup")
	Peirce = player.WavePeirce
	damage_amount = player.WaveDamage
	Life = player.WaveRange
	direction = get_local_mouse_position()
	look_at(get_global_mouse_position())
	await get_tree().create_timer(Life).timeout 
	queue_free()
	pass



func _process(delta: float) -> void:
	velocity = direction.normalized() * speed
	move_and_slide()
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
		if body.has_method("TakeDamageE"):
			body.TakeDamageE(damage_amount)
			if Peirce > 0:
				Peirce = Peirce - 1
			else: 
				queue_free()
