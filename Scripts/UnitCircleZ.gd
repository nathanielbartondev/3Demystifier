class_name UnitCircleZ extends Node3D

var HideRotnInfo:bool = false

@onready var UnitCircleXMarker = get_node("../UnitCircleX/UnitCircleX_Bound/RotnMarkerX")
@onready var UnitCircleYMarker = get_node("../UnitCircleY/UnitCircleY_Bound/RotnMarkerY")
@onready var TransformWindow:TransformUI = get_node("/root/SceneRoot/TransformWindow")


func _ready() -> void:
    TransformWindow.rotnZ_changed.connect(_on_rotn_z_changed)
    TransformWindow.z_rotn_info_toggled.connect(_on_z_rotn_info_toggled)

func _process(_delta: float) -> void:
    # Using XYZ Euler rotations, so X + Y gimbals affect Z gimbal
    $UnitCircleZ_Bound.rotation.x = UnitCircleXMarker.rotation.x
    $UnitCircleZ_Bound.rotation.y = UnitCircleYMarker.rotation.y

    self.global_position.x = TransformWindow.TranslateX
    self.global_position.y = TransformWindow.TranslateY
    self.global_position.z = TransformWindow.TranslateZ

func _on_rotn_z_changed(rotnZ_degrees, rotnZ_radians):
    $UnitCircleZ_Bound/RotnMarkerZ.rotation.z = rotnZ_radians
    $UnitCircleZ_Bound/RotnMarkerZ/INFO_RotnMarkerRotn.text = \
    "%.2f"%(rotnZ_degrees) + " deg, " + "%.2f"%(rotnZ_radians/PI) + "π rad"

# Hide Z rotation info if toggled via Transform UI
func _on_z_rotn_info_toggled(state):
    var rotnInfoLabels = find_children("INFO_*", "Label3D", true)
    for label in rotnInfoLabels:
        label.visible = state
