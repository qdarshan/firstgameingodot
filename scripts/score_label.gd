extends Label

func _ready() -> void:
	GameManager.connect("score_changed", self._on_score_changed)
	_on_score_changed(GameManager.score) 

func _on_score_changed(new_score: int) -> void:
	self.text = "Score: " + str(new_score)
