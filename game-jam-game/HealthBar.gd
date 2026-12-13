extends ProgressBar

@export var Bar2: ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void: 
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func SetHealth(health, max_health):
	value = health
	max_value = max_health
	await get_tree().create_timer(0.2).timeout 
	if Bar2.has_method("SetHealth"):
		Bar2.SetHealth(health, max_health)
