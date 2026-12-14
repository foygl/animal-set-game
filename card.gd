extends TextureButton

var card: Dictionary = {}

signal update_finished

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_card(c: Dictionary):
	disabled = true
	visible = false
	$Hint.visible = false
	$Selected.visible = false
	
	if c == null || c.is_empty():
		card = {}
		update_finished.emit()
	else:
		card = c
		
		texture_normal = load("res://assets/%s/%s_%s_%s_%s.png" % [c.deck, c.animal, c.pattern, c.colour, c.number])
		
		$CardUpdateTimer.start()

func get_card() -> Dictionary:
	return card

func _on_toggled(toggled_on: bool) -> void:
	$Hint.visible = false
	$Selected.visible = toggled_on

func _on_card_update_timer_timeout() -> void:
	disabled = false
	visible = true
	button_pressed = false
	update_finished.emit()

func show_hint() -> void:
	$Hint.visible = true
	$Selected.visible = false
	button_pressed = false
	$HintTimer.start()

func _on_hint_timer_timeout() -> void:
	$Hint.visible = false

func deselect() -> void:
	$Selected.visible = false
	$Hint.visible = false
	button_pressed = false
