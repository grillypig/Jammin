extends CharacterBody2D
@export var Horizontal_Speed = 100
@export var Vertical_Speed = 100
@export var damage_amount = 10
@export var can_move = false
@export var delay = 0.0
@export var rotation_speed = 0
@export var Health = 100
var April = Node2D

func _ready() -> void:
	April = %April
	pass

func _physics_process(delta: float) -> void:
	if can_move == true:
		velocity.x = Horizontal_Speed
		velocity.y = Vertical_Speed
		rotation += rotation_speed * delta
	else:
		velocity.x = 0
		velocity.y = 0
	
	move_and_slide()


func TakeDamageE(amount: int):
	Health -= amount
	print(Health)
	if (Health <= 0):
		Die()
	

func Die():
	
	April.Level_Up(1)
	queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("TakeDamageP"):
		body.TakeDamageP(damage_amount)
	pass # Replace with function body.
