extends Node

signal coins_changed(coins: int)

@export var points = 0 : set = _set_coins

func _set_coins(_coins:int):
	points = _coins
	coins_changed.emit(points)
