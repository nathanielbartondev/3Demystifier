class_name WorldGrid extends MeshInstance3D

@onready var TransformWindow:TransformUI = get_node("/root/SceneRoot/TransformWindow")
@onready var WorldAxis_X = get_node("../WorldAxis_X")
@onready var WorldAxis_Y = get_node("../WorldAxis_Y")
@onready var WorldAxis_Z = get_node("../WorldAxis_Z")

func _ready() -> void:
    TransformWindow.world_grid_toggled.connect(_on_world_grid_toggled)
    TransformWindow.world_axes_toggled.connect(_on_world_axes_toggled)

func _on_world_grid_toggled(state: bool):
    self.visible = state

func _on_world_axes_toggled(state: bool):
    WorldAxis_X.visible = state
    WorldAxis_Y.visible = state
    WorldAxis_Z.visible = state
