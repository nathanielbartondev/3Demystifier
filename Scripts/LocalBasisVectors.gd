class_name LocalBasisVectors extends Node3D

# Grabbing refs to important nodes to make code more readable & writeable
@onready var BasisX_Endpt = $BasisX/Endpoint
@onready var BasisY_Endpt = $BasisY/Endpoint
@onready var BasisZ_Endpt = $BasisZ/Endpoint

@onready var BasisX_Loc = $BasisX/Endpoint/BasisX_Loc
@onready var BasisY_Loc = $BasisY/Endpoint/BasisY_Loc
@onready var BasisZ_Loc = $BasisZ/Endpoint/BasisZ_Loc

func _ready() -> void:
    # Prevent unwanted scaling
    self.set_disable_scale(true)
    $BasisX/Endpoint/BasisX_Loc.set_disable_scale(true)
    $BasisY/Endpoint/BasisY_Loc.set_disable_scale(true)
    $BasisZ/Endpoint/BasisZ_Loc.set_disable_scale(true)
    
    get_node("../../TransformWindow").x_basis_loc_info_toggled.connect(_on_x_basis_loc_info_toggled)
    get_node("../../TransformWindow").y_basis_loc_info_toggled.connect(_on_y_basis_loc_info_toggled)
    get_node("../../TransformWindow").z_basis_loc_info_toggled.connect(_on_z_basis_loc_info_toggled)
    
    get_node("../../TransformWindow").scalarX_changed.connect(_on_scalar_x_changed)
    get_node("../../TransformWindow").scalarY_changed.connect(_on_scalar_y_changed)
    get_node("../../TransformWindow").scalarZ_changed.connect(_on_scalar_z_changed)
    
    get_node("../../TransformWindow").local_basis_vectors_toggled.connect(_on_local_basis_vectors_toggled)

func _process(_delta: float) -> void:
    BasisX_Loc.text = \
        str("loc: (%.2f" % BasisX_Endpt.global_position.x + \
        ", %.2f" % BasisX_Endpt.global_position.y + \
        ", %.2f" % BasisX_Endpt.global_position.z + ")")
    BasisY_Loc.text = \
        str("loc: (%.2f" % BasisY_Endpt.global_position.x + \
        ", %.2f" % BasisY_Endpt.global_position.y + \
        ", %.2f" % BasisY_Endpt.global_position.z + ")")
    BasisZ_Loc.text = \
        str("loc: (%.2f" % BasisZ_Endpt.global_position.x + \
        ", %.2f" % BasisZ_Endpt.global_position.y + \
        ", %.2f" % BasisZ_Endpt.global_position.z + ")")

func _on_x_basis_loc_info_toggled(state):
    BasisX_Loc.visible = state

func _on_y_basis_loc_info_toggled(state):
    BasisY_Loc.visible = state

func _on_z_basis_loc_info_toggled(state):
    BasisZ_Loc.visible = state

func _on_scalar_x_changed(scalarX):
    $BasisX.scale.x = scalarX

func _on_scalar_y_changed(scalarY):
    $BasisY.scale.y = scalarY

func _on_scalar_z_changed(scalarZ):
    $BasisZ.scale.z = scalarZ

func _on_local_basis_vectors_toggled(state):
    self.visible = state
