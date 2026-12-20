extends CanvasLayer

@onready var normal_cards : Array[Card] = $Cards.cards
@onready var token_cards : Array[Card] = $TokenCards.token_cards
@onready var line_edit := $LineEdit
@onready var guess_1 := $Guesses/Guess1
@onready var guess_2 := $Guesses/Guess2
@onready var guess_3 := $Guesses/Guess3
@onready var guess_4 := $Guesses/Guess4
@onready var guess_5 := $Guesses/Guess5
@onready var guess_6 := $Guesses/Guess6
@onready var answer_reveal := $Guesses/AnswerReveal
@onready var item_list := $ItemList
@onready var game_over_text := $GameOverText
@onready var reset_button := $ResetButton
@onready var help_button := $HelpButton
@onready var help_text := $HelpText
@onready var category_scene := preload("res://Scenes/category.tscn")
var guesses = 0
var cards: Array[Card]
var answer: Card
var selected = 0
var hold_timer = 0.0
var repeat_delay = 0.3
var repeat_rate = 0.08

func _ready() -> void:
	_reset(normal_cards)

func _reset(card_list: Array[Card]):
	guesses = 0
	line_edit.text = ""
	line_edit.editable = true
	game_over_text.text = ""

	for guess_row in [guess_1, guess_2, guess_3, guess_4, guess_5, guess_6, answer_reveal]:
		for child in guess_row.get_children():
			child.queue_free()

	cards = card_list
	answer = cards.pick_random()

	cards.sort_custom(
		func(a: Card, b: Card) -> bool:
			return a.card_name < b.card_name
	)

	item_list.clear()
	item_list.visible = false
	help_text.visible = false

func _on_line_edit_text_submitted(new_text: String):
	for card in cards:
		if card.card_name.to_lower() == new_text.to_lower():
			line_edit.text = ""
			item_list.clear()
			item_list.visible = false
			line_edit.editable = false
			for i in range(7):
				var category = category_scene.instantiate()
				category.modulate.a = 0
				if (guesses == 0):
					guess_1.add_child(category)
				elif (guesses == 1):
					guess_2.add_child(category)
				elif (guesses == 2):
					guess_3.add_child(category)
				elif (guesses == 3):
					guess_4.add_child(category)
				elif (guesses == 4):
					guess_5.add_child(category)
				elif (guesses == 5):
					guess_6.add_child(category)
				category.evaluate(card, answer, i)
				var tween = create_tween().set_parallel(true)
				tween.tween_property(category, "position:y", category.position.y, 0.19).from(category.position.y + 100)
				tween.tween_property(category, "modulate:a", 1.0, 0.2)
				await tween.finished
			line_edit.editable = true
			guesses += 1
			if guesses >= 6 or card.card_name == answer.card_name:
				line_edit.editable = false
				line_edit.release_focus()
				if DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD):
					DisplayServer.virtual_keyboard_hide()
				if (card.card_name == answer.card_name):
					game_over_text.text = "you winnnnnnnnnn"
				else:
					for i in range(7):
						var category = category_scene.instantiate()
						category.modulate.a = 0
						answer_reveal.add_child(category)
						category.evaluate(answer, answer, i)
						var tween = create_tween().set_parallel(true)
						tween.tween_property(category, "position:y", category.position.y, 0.19).from(category.position.y + 100)
						tween.tween_property(category, "modulate:a", 1.0, 0.2)
					game_over_text.text = "answer: " + answer.card_name
			return
	if item_list.item_count > 0:
		line_edit.text = item_list.get_item_text(selected)
		line_edit.caret_column = line_edit.text.length()

func _on_line_edit_text_changed(new_text: String) -> void:
	item_list.clear()
	item_list.visible = false
	if new_text.is_empty():
		return
	for card in cards:
		if (item_list.item_count >= 10):
			break
		if card.card_name.to_lower().begins_with(new_text.to_lower()):
			item_list.add_item(card.card_name, card.image)
	for card in cards:
		if (item_list.item_count >= 10):
			break
		if !card.card_name.to_lower().begins_with(new_text.to_lower()) and card.card_name.to_lower().contains(new_text.to_lower()):
			item_list.add_item(card.card_name, card.image)
	item_list.fixed_icon_size = Vector2i(48, 48)
	item_list.custom_minimum_size.y = min(item_list.item_count, 4) * 60
	item_list.visible = item_list.item_count > 0
	if item_list.item_count > 0:
		selected = 0
		item_list.select(0)

func _on_item_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
	if mouse_button_index != MOUSE_BUTTON_LEFT:
		return
	line_edit.text = item_list.get_item_text(index)
	line_edit.caret_column = line_edit.text.length()
	line_edit.grab_focus()

func _on_item_list_item_activated(index: int) -> void:
	_on_line_edit_text_submitted(item_list.get_item_text(index))

func _process(delta):
	if !line_edit.has_focus() or item_list.item_count == 0:
		return
	if Input.is_action_pressed("ui_down"):
		hold_timer -= delta
		if hold_timer <= 0:
			selected = (selected + 1) % item_list.item_count
			item_list.select(selected)
			item_list.ensure_current_is_visible()
			hold_timer = repeat_rate
	elif Input.is_action_pressed("ui_up"):
		hold_timer -= delta
		if hold_timer <= 0:
			selected = (selected - 1 + item_list.item_count) % item_list.item_count
			item_list.select(selected)
			item_list.ensure_current_is_visible()
			hold_timer = repeat_rate
	else:
		hold_timer = repeat_delay

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if !(line_edit.get_global_rect().has_point(event.position) and line_edit.visible) \
		and !(item_list.get_global_rect().has_point(event.position) and item_list.visible) \
		and !(help_text.get_global_rect().has_point(event.position) and help_text.visible) \
		and !(help_button.get_global_rect().has_point(event.position) and help_button.visible):
			line_edit.release_focus()
			item_list.visible = false
			help_text.visible = false
			if DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD):
				DisplayServer.virtual_keyboard_hide()
		else:
			item_list.visible = item_list.item_count > 0 and !help_button.has_focus()
	if !line_edit.has_focus() or item_list.item_count == 0:
		return
	if event.is_action_pressed("ui_down"):
		selected = (selected + 1) % item_list.item_count
		item_list.select(selected)
		item_list.ensure_current_is_visible()
		get_viewport().set_input_as_handled()
	if event.is_action_pressed("ui_up"):
		selected = (selected - 1 + item_list.item_count) % item_list.item_count
		item_list.select(selected)
		item_list.ensure_current_is_visible()
		get_viewport().set_input_as_handled()
	if event.is_action_pressed("ui_focus_next"):
		_on_line_edit_text_submitted(item_list.get_item_text(selected))
	if event.is_action_pressed("ui_cancel"):
		item_list.visible = false
		line_edit.release_focus()
		if DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD):
			DisplayServer.virtual_keyboard_hide()

func _on_reset_button_pressed() -> void:
	_reset(normal_cards)

func _on_reset_plus_button_pressed() -> void:
	_reset(normal_cards + token_cards)

func _on_line_edit_focus_entered() -> void:
	if line_edit.editable and DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD):
		DisplayServer.virtual_keyboard_show(line_edit.text)

func _on_submit_button_pressed() -> void:
	_on_line_edit_text_submitted(line_edit.text)

func _on_help_button_pressed() -> void:
	help_text.visible = !help_text.visible

func _on_help_button_focus_entered() -> void:
	item_list.visible = false
