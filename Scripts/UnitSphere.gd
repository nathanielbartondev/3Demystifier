extends Node3D

func _ready() -> void:
    get_node("/root/SceneRoot/TransformWindow").euler_gimbals_toggled.connect(_on_euler_gimbals_toggled)

func _on_euler_gimbals_toggled(state):
    self.visible = state
