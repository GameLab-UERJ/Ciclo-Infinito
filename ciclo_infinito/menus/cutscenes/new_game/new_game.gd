extends VideoStreamPlayer


var hall_do_queijo : PackedScene = preload("uid://bgv1wic2ps8oa")


var _is_skip_cutscene_message_showing : bool = false


@onready var skip_scene_label: Label = $SkipSceneLabel


func _input(event: InputEvent) -> void:
	if event.is_action_released("pause") or event.is_action_released("interact"):
		if _is_skip_cutscene_message_showing:
			_on_finished()
		else:
			_is_skip_cutscene_message_showing = true
			skip_scene_label.show()


func _on_finished() -> void:
	get_tree().change_scene_to_packed(hall_do_queijo)
