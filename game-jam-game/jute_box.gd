extends AudioStreamPlayer
var Normal: AudioStream = preload("res://Audio/obsidian.wav")
var Trippin: AudioStream = preload("res://Audio/STARLIGHTAVENGER.wav")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play()
	
	pass # Replace with function body.

func PlayerNormal():
	self.stream = Normal
	play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func Check():
	if self.stream == Trippin:
		PlayerNormal()

func PlayPower():
	self.stream = Trippin
	play()

func _on_finished() -> void:
	play()
	pass # Replace with function body.
