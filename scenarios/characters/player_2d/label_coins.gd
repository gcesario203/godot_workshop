extends Label

func _ready() -> void:
	GameManager.coins_changed.connect(update_text)
	update_text(0)
	
	
func update_text(coins: int):
	text = "Moedas: " + str(coins)
