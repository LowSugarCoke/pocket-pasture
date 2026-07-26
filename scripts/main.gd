extends Node2D

const ANIMAL_SCENE := preload("res://scenes/animal.tscn")

const BASE_ANIMAL_COST := 10
const COST_INCREMENT := 5
const SAVE_PATH := "user://savegame.json"

const ANIMALS_PER_ROW := 6
const ANIMAL_SPACING := Vector2(80, 80)
const ANIMAL_ORIGIN := Vector2(100, 250)

@onready var animal_container: Node2D = $AnimalContainer
@onready var coins_label: Label = $HUD/Margin/VBox/CoinsRow/CoinsLabel
@onready var buy_button: Button = $HUD/Margin/VBox/BuyButton

var coins := 0
var animals: Array[Animal] = []


func _ready() -> void:
	buy_button.pressed.connect(_on_buy_button_pressed)
	load_game()
	_update_ui()


func _on_buy_button_pressed() -> void:
	var cost := _current_animal_cost()
	if coins < cost:
		return
	coins -= cost
	_spawn_animal()
	_update_ui()
	save_game()


func _current_animal_cost() -> int:
	return BASE_ANIMAL_COST + animals.size() * COST_INCREMENT


func _spawn_animal(save_data: Dictionary = {}) -> void:
	var animal := ANIMAL_SCENE.instantiate() as Animal
	animal.position = _next_animal_position()
	animal.coin_produced.connect(_on_animal_coin_produced)
	animal_container.add_child(animal)
	animals.append(animal)
	if not save_data.is_empty():
		animal.load_save_data(save_data)


func _next_animal_position() -> Vector2:
	var index := animals.size()
	var row := index / ANIMALS_PER_ROW
	var col := index % ANIMALS_PER_ROW
	return ANIMAL_ORIGIN + Vector2(col * ANIMAL_SPACING.x, row * ANIMAL_SPACING.y)


func _on_animal_coin_produced(amount: int) -> void:
	coins += amount
	_update_ui()
	save_game()


func _update_ui() -> void:
	coins_label.text = "Coins: %d" % coins
	var cost := _current_animal_cost()
	buy_button.text = "Buy Animal (%d coins)" % cost
	buy_button.disabled = coins < cost


func save_game() -> void:
	var animal_data: Array = []
	for animal in animals:
		animal_data.append(animal.get_save_data())
	var save_data := {
		"coins": coins,
		"animals": animal_data,
	}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data))


func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		coins = BASE_ANIMAL_COST
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		coins = BASE_ANIMAL_COST
		return
	coins = parsed.get("coins", BASE_ANIMAL_COST)
	for data in parsed.get("animals", []):
		_spawn_animal(data)
