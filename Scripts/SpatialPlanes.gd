class_name SpatialPlanes extends Node3D

# SpatialPlanes scene must be child of LocalBasisVectors scene
@onready var LocalBasisX:MeshInstance3D = get_node("../LocalBasisVectors").find_child("BasisX")
@onready var LocalBasisY:MeshInstance3D = get_node("../LocalBasisVectors").find_child("BasisY")
@onready var LocalBasisZ:MeshInstance3D = get_node("../LocalBasisVectors").find_child("BasisZ")

func _ready() -> void:
    # Disable inherited scale; scale is edited more selectively in _process()
    self.set_disable_scale(true)
    get_node("../../TransformWindow").spatial_planes_toggled.connect(_on_spatial_planes_toggled)


func _process(_delta: float) -> void:
    $SpatialPlaneX.rotation = LocalBasisX.rotation
    $SpatialPlaneY.rotation = LocalBasisY.rotation
    $SpatialPlaneZ.rotation = LocalBasisZ.rotation
    
    # This is so chopped ngl, but should grab the scale values for DemoMesh in
    # main scene tree (UnitSphere.tscn)
    # Idea here is to avoid scaling in each plane's orthagonal axis, which leads
    # to weird visual distortions that are irrelevant to mathematical visualization
    $SpatialPlaneX.scale.y = get_parent().scale.y
    $SpatialPlaneX.scale.z = get_parent().scale.z

    $SpatialPlaneY.scale.x = get_parent().scale.x
    $SpatialPlaneY.scale.z = get_parent().scale.z

    $SpatialPlaneZ.scale.x = get_parent().scale.x
    $SpatialPlaneZ.scale.y = get_parent().scale.y

func _on_spatial_planes_toggled(state:bool):
    self.visible = state
