class_name UnitCircleY extends Node3D

var HideRotnInfo:bool = false

@onready var UnitCircleXMarker = get_node("../UnitCircleX/UnitCircleX_Bound/RotnMarkerX")
@onready var TransformWindow:TransformUI = get_node("/root/SceneRoot/TransformWindow")

func _ready() -> void:
    TransformWindow.rotnY_changed.connect(_on_rotn_y_changed)
    TransformWindow.y_rotn_info_toggled.connect(_on_y_rotn_info_toggled)
    
func _process(_delta: float) -> void:
    # XYZ Euler rotations, so X gimbal affects Y gimbal
    $UnitCircleY_Bound.rotation.x = UnitCircleXMarker.rotation.x

    self.global_position.x = TransformWindow.TranslateX
    self.global_position.y = TransformWindow.TranslateY
    self.global_position.z = TransformWindow.TranslateZ


func _on_rotn_y_changed(rotnY_degrees, rotnY_radians):
    $UnitCircleY_Bound/RotnMarkerY.rotation.y = rotnY_radians
    $UnitCircleY_Bound/RotnMarkerY/INFO_RotnMarkerRotn.text = \
    "%.2f"%(rotnY_degrees) + " deg, " + "%.2f"%(rotnY_radians/PI) + "π rad"

# Hide Y rotation info if toggled via Transform UI
func _on_y_rotn_info_toggled(state):
    var rotnInfoLabels = find_children("INFO_*", "Label3D", true)
    for label in rotnInfoLabels:
        label.visible = state
