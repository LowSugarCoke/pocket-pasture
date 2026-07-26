extends Node2D
class_name Animal

## Time in seconds a baby animal takes to become grown.
const GROWTH_TIME := 6.0
## Time in seconds between coin payouts once grown.
const COIN_INTERVAL := 4.0
## Coins produced per payout.
const COIN_VALUE := 5

const BABY_TEXTURE := preload("res://assets/sprites/animal_baby.svg")
const GROWN_TEXTURE := preload("res://assets/sprites/animal_grown.svg")

signal grown
signal coin_produced(amount: int)

@onready var sprite: Sprite2D = $Sprite

var age := 0.0
var is_grown := false
var coin_timer := 0.0


func _process(delta: float) -> void:
	if not is_grown:
		age += delta
		if age >= GROWTH_TIME:
			_become_grown()
	else:
		coin_timer += delta
		if coin_timer >= COIN_INTERVAL:
			coin_timer -= COIN_INTERVAL
			coin_produced.emit(COIN_VALUE)


func _become_grown() -> void:
	is_grown = true
	sprite.texture = GROWN_TEXTURE
	grown.emit()


## Returns this animal's state as data that can be written to a save file.
func get_save_data() -> Dictionary:
	return {
		"age": age,
		"is_grown": is_grown,
	}


## Restores this animal's state from data previously returned by get_save_data().
func load_save_data(data: Dictionary) -> void:
	age = data.get("age", 0.0)
	is_grown = data.get("is_grown", false)
	coin_timer = 0.0
	sprite.texture = GROWN_TEXTURE if is_grown else BABY_TEXTURE
