class_name UnitCircleX extends Node3D

var HideRotnInfo:bool = false

@onready var TransformWindow:TransformUI = get_node("/root/SceneRoot/TransformWindow")

func _ready():
    TransformWindow.rotnX_changed.connect(_on_rotn_x_changed)
    TransformWindow.x_rotn_info_toggled.connect(_on_x_rotn_info_toggled)

func _process(_delta: float) -> void:
    self.global_position.x = TransformWindow.TranslateX
    self.global_position.y = TransformWindow.TranslateY
    self.global_position.z = TransformWindow.TranslateZ

func _on_rotn_x_changed(rotnX_degrees, rotnX_radians):
    $UnitCircleX_Bound/RotnMarkerX.rotation.x = rotnX_radians
    $UnitCircleX_Bound/RotnMarkerX/INFO_RotnMarkerRotn.text = \
    "%.2f"%(rotnX_degrees) + " deg, " + "%.2f"%(rotnX_radians/PI) + "π rad"

# Hide X rotation info if toggled via Transform UI
func _on_x_rotn_info_toggled(state):
    var rotnInfoLabels = find_children("INFO_*", "Label3D", true)
    for label in rotnInfoLabels:
        label.visible = state
