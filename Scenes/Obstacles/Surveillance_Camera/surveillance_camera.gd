extends Area2D


func _ready():
	var tween := create_tween()
	tween.set_loops()
	tween.tween_property(self, "rotation", deg_to_rad(45), 3.0)
	tween.tween_property(self, "rotation", deg_to_rad(-45), 3.0)



func _on_body_entered(body: Node2D) -> void:
	print("Body entered")
	if body.is_in_group("Player"):
		print("detected player")


func _on_body_exited(body: Node2D) -> void:
	print("Body exited")
	if body.is_in_group("Player"):
		print("exiteddd player")
