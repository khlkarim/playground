extends Control

@export var money_label: Label
var status_override: String = ""

func _process(_delta):
	if status_override != "":
		money_label.text = status_override
	else:
		money_label.text = "Coins: %d" % GameManager.money

func set_status(new_status: String) -> void:
	print(new_status)
	status_override = new_status
