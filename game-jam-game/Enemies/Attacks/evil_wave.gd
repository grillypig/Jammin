extends CharacterBody2D
var Player: Node2D
var Direction
const SPEED = 80.0
var damage_amount = 10

func _ready() -> void:
	Player = get_tree().get_first_node_in_group("PlayerGroup")
	look_at(Player.global_position)
	Direction = (Player.global_position - self.global_position).normalized()
	await get_tree().create_timer(3).timeout
	queue_free()


func _physics_process(delta: float) -> void:
	velocity = Direction * SPEED
	move_and_slide()
	



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("TakeDamageP"):
		body.TakeDamageP(damage_amount)
		queue_free()
	pass # Replace with function body.
