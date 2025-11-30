extends Label

func _ready() -> void:
	GameManager.connect("high_score_changed", self._on_high_score_changed)
	_on_high_score_changed(GameManager.high_score) 

func _on_high_score_changed(new_score: int) -> void:
	self.text = "High Score: " + str(new_score)
