extends Label

@export var player_name: String

func add_score():
	if player_name == "P1":
		text = "P1 Score: " + str(Global.player1_score)
	if player_name == "P2":
		text = "P2 Score: " + str(Global.player2_score)

func _process(delta: float) -> void:
	add_score()
