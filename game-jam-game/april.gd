extends CharacterBody2D
var DefaultSPEED = 250
var SPEED = 250.0
var Last_Direction: Vector2 = Vector2.RIGHT
var can_take_damage = true
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var maxhealth: int = 100
@onready var health = maxhealth
@export var HealthBar: ProgressBar
@export var AMP = Node2D
@export var sounds: Array[AudioStream] = []
var wave_Attack = PackedScene
var WaveInstance
var LV = 1
var can_attack: bool
@onready var streamer = $AudioStreamPlayer

#Wave Attack Variables
var WaveSpeed: float = 1.5
var AttackSpeedMult: int = 1
var WaveRange = 0.5
var WavePeirce = 0
var WaveDamage = 50
var JuteBox


func _ready() -> void:
	can_attack = true
	if HealthBar.has_method("SetHealth"):
		HealthBar.SetHealth(health, maxhealth)
	wave_Attack = preload("res://wave_attack.tscn")
	AMP = %AMP
	JuteBox = get_tree().get_first_node_in_group("JuteBoxGroup")

func _process(delta: float) -> void:
	process_attacks()
	process_movement()
	move_and_slide()

func process_attacks  () -> void:
	if can_attack == true:
		if Input.is_action_just_pressed("Click"):
			can_attack = false
			WaveInstance = wave_Attack.instantiate()
			WaveInstance.position = Vector2(global_position)
			get_tree().root.add_child(WaveInstance)
			await get_tree().create_timer(WaveSpeed / AttackSpeedMult).timeout
			can_attack = true
	

func process_movement () -> void: 
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	
	var direction := Input.get_vector("left", "right", "up", "down")
	
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		Last_Direction = direction
	else:
		velocity = Vector2.ZERO
	
	Process_Animation(Last_Direction)
	
func Process_Animation (direction) -> void:
	if velocity != Vector2.ZERO:
		play_animation("Walk", direction)
	else:
		play_animation("Idle", direction)
	
func play_animation(Prefix: String, dir: Vector2) -> void:
	if dir.x > 0:
		animated_sprite_2d.play(Prefix + "_Right")
	elif dir.x < 0:
		animated_sprite_2d.play(Prefix + "_Left")
	elif dir.y > 0:
		animated_sprite_2d.play(Prefix + "_Down")
	elif dir.y < 0:
		animated_sprite_2d.play(Prefix + "_Up")


func TakeDamageP(amount: int) -> void:
	JuteBox.Check()
	streamer.stream = preload("res://April_Stuff/Sounds/HurtSound.wav")
	streamer.volume_db = -4
	streamer.play()
	health -= amount
	health == clamp(health, 0, maxhealth)
	LV = 1
	SPEED = DefaultSPEED
	AttackSpeedMult = 1
	WaveRange = 0.5
	AMP.Set_Level(LV)
	if HealthBar.has_method("SetHealth"):
		HealthBar.SetHealth(health, maxhealth)
	if health <= 0:
		Die()


func CheckHealth():
	if HealthBar.has_method("SetHealth"):
		HealthBar.SetHealth(health, maxhealth)
	pass

func Level_Up(Up: int):
	print("LevelUP")
	LV = LV + Up
	if LV <= 11:
		AMP.Set_Level(LV)
		streamer.stream = sounds[LV - 2]
		streamer.volume_db = 20
		streamer.play()
	if LV == 11:
		JuteBox.PlayPower()
		PowerTrip()
	
	pass

func PowerTrip():
	AttackSpeedMult = 2
	SPEED = DefaultSPEED * 1.5
	WaveRange = 1


func Die() -> void:
	for enemy in get_tree().get_nodes_in_group("Enemies"):
		enemy.queue_free()
	for Attack in get_tree().get_nodes_in_group("Attacks"):
		Attack.queue_free()
	can_take_damage = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
	pass
