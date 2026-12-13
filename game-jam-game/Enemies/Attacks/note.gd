extends CharacterBody2D


var SPEED = 200.0
var Player
var Direction
var CanMove = false
var damage_amount = 10

func _ready() -> void:
	Player = get_tree().get_first_node_in_group("PlayerGroup")
	await get_tree().create_timer(1).timeout
	CanMove = true
	await get_tree().create_timer(4).timeout
	queue_free()

func _process(delta: float) -> void:
	if CanMove == true:
		Direction = (Player.global_position - self.global_position).normalized()
		velocity = Direction * SPEED
	move_and_slide()
	




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("TakeDamageP"):
		body.TakeDamageP(damage_amount)
		queue_free()
	pass # Replace with function body.
