extends AnimatedSprite2D
const player = ("res://april.tscn")
var PLV = 1
var Numb

func Set_Level(LV: int):
	PLV = LV
	Numb = str(PLV)
	self.play(Numb + "_LV")
	pass
