# Copyright (c) 2026 Jonathyn Stiverson
# Licensed under CC BY-NC-ND 4.0
# Personal study and inspiration only. No derivatives, no commercial use.

## Main event handler for the game. Manages the lifecycle of subscriptions
##	and distributes events to their subscribers.
extends Node

var _subscribers: Dictionary[String, Array] = {}

## Subscribe to an event. Whenever an event with that ID is published,
##	the callable will be called with the event.
func subscribe(id: String, callable: Callable) -> void:
	assert(id != "" and id != null)
	assert(callable.is_valid())

	if not _subscribers.has(id):
		_subscribers[id] = []

	_subscribers[id].append(callable)

## Unsubscribes a callable from an event. When an event with that ID is published,
##	the callable will no longer be called with the event.
func unsubscribe(id: String, callable: Callable) -> void:
	assert(id != "" and id != null)
	assert(_subscribers.has(id))
	assert(_subscribers[id].has(callable))

	_subscribers[id].erase(callable)

	if _subscribers[id].is_empty():
		_subscribers.erase(id)

## Publish an Event to the EventBus. Any callable subscribed to the Event's
##	ID will be called with the event passed into it. If nothing is subscribed
##	to the Event's ID, the event is skipped.
func publish(event: Event) -> void:
	assert(is_instance_valid(event))
	assert(event.get("id"))

	@warning_ignore("unsafe_property_access")
	if not _subscribers.has(event.id): return

	@warning_ignore("unsafe_property_access")
	for subscriber: Callable in _subscribers[event.id]:
		subscriber.call(event)
