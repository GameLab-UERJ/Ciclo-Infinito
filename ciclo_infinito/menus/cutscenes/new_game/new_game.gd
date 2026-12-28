extends VideoStreamPlayer

var hall_do_queijo : PackedScene = preload("uid://bgv1wic2ps8oa")


func _input(event: InputEvent) -> void:
	if event.is_action_released("pause") or event.is_action_released("interact"):
		_on_finished()


func _on_finished() -> void:
	get_tree().change_scene_to_packed(hall_do_queijo)
