extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


@export var rotation_speed := 1.0

func _process(delta):
	rotation += rotation_speed * delta


func _on_body_entered(body: Node2D) -> void:
	print("Body entered")
	if body.is_in_group("Player"):
		print("detected player")


func _on_body_exited(body: Node2D) -> void:
	print("Body exited")
	if body.is_in_group("Player"):
		print("exiteddd player")
