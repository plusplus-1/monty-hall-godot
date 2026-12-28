extends Control

@onready var switch: ProgressBar = $Switching
@onready var staying: ProgressBar = $Staying


# Called when the node enters the scene tree for the first time.
func update(count,switch_count,stay_count):
	staying.value = float(stay_count)/float(count) * 100
	switch.value = float(switch_count)/float(count) *100
