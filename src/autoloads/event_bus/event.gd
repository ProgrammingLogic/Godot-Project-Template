# Copyright (c) 2026 Jonathyn Stiverson
# Licensed under CC BY-NC-ND 4.0
# Personal study and inspiration only. No derivatives, no commercial use.

@abstract
class_name Event extends RefCounted

func _init() -> void:
	assert(self.get("id"))
