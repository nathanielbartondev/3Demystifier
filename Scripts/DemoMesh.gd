extends MeshInstance3D

@onready var TransformWindow:TransformUI = get_node("../TransformWindow")

func _ready() -> void:
    TransformWindow.scalarX_changed.connect(_on_scalar_x_changed)
    TransformWindow.scalarY_changed.connect(_on_scalar_y_changed)
    TransformWindow.scalarZ_changed.connect(_on_scalar_z_changed)

# Propagate Rotation & Scale changes to mesh
func _process(_delta: float) -> void:
    # Apply rotations (XYZ Euler)
    self.rotation.x = \
    get_node("../UnitSphere/UnitCircleX/UnitCircleX_Bound/RotnMarkerX").rotation.x
    self.rotation.y = \
    get_node("../UnitSphere/UnitCircleY/UnitCircleY_Bound/RotnMarkerY").rotation.y
    self.rotation.z = \
    get_node("../UnitSphere/UnitCircleZ/UnitCircleZ_Bound/RotnMarkerZ").rotation.z

    # Apply Translations
    self.global_position.x = TransformWindow.TranslateX
    self.global_position.y = TransformWindow.TranslateY
    self.global_position.z = TransformWindow.TranslateZ

## SIGNAL CALLBACKS ##
# Scalar changes
func _on_scalar_x_changed(scalar_x:float):
    self.scale.x = scalar_x

func _on_scalar_y_changed(scalar_y:float):
    self.scale.y = scalar_y

func _on_scalar_z_changed(scalar_z:float):
    self.scale.z = scalar_z
