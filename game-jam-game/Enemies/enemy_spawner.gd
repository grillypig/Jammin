extends Node2D
@export var Basic_enemies: Array[PackedScene] = []
var wave: int
var DidOneWave = false
@export var ShopItems: Array[PackedScene] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SpawnBasicWave(5)
	DidOneWave = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if DidOneWave == true:
		if get_tree().get_nodes_in_group("Enemies").size() <= 0:
			wave = wave + 1
			var BasicIntensity = wave + 5
			SpawnBasicWave(BasicIntensity)
	pass

func SpawnBasicWave(intensity: int):
	
	
	for i in range(intensity):
		var Enemy = Basic_enemies.pick_random()
		var EnSpawn = Enemy.instantiate()
		var PosX = randf_range(626, 1301)
		var PosY = randf_range(222, 866)
		EnSpawn.add_to_group("Enemies")
		EnSpawn.position = Vector2(PosX, PosY)
		get_tree().root.call_deferred("add_child", EnSpawn)
		
	if wave == 3 || wave == 6 || wave == 9 || wave == 20:
		var Item1 = ShopItems.pick_random()
		var Item1Spawn = Item1.instantiate()
		Item1Spawn.position = Vector2(960, 540)
		get_tree().root.call_deferred("add_child", Item1Spawn)
		get_tree().paused = true
