# Copyright (c) 2026 Jonathyn Stiverson
# Licensed under CC BY-NC-ND 4.0
# Personal study and inspiration only. No derivatives, no commercial use.

## Main entry point for the  game.
## Responsible for setting up the World layers and coordinating high-level systems.
class_name Main extends Node


func _ready() -> void:
	EventBus.subscribe(QuitGameEvent.id, _on_quit_game_event)
	await _load_game()


## Executed when the Main node exists the tree. Cleanup gracefully here.
func _exit_tree() -> void:
	EventBus.unsubscribe(QuitGameEvent.id, _on_quit_game_event)


## Listen for input. By default, the "restart" event causes the game to restart for easy debugging.
func _input(event: InputEvent) -> void:
	if event.is_action_released("restart"):
		await _load_game()


## Load anything required for the game to function here.
func _load_game() -> void:
	pass


## Quit the game gracefully.
func _quit() -> void:
	get_tree().quit()


## Process notifications sent by the Godot engine.
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		_quit()


## Process game quit events published to the EventBus.
func _on_quit_game_event(_event: QuitGameEvent) -> void:
	_quit()
