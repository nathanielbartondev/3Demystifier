class_name TransformUI extends Control

## FIELDS ##
var RotnX_Deg:float = 0.0
var RotnX_Rad:float = 0.0

var RotnY_Deg:float = 0.0
var RotnY_Rad:float = 0.0

var RotnZ_Deg:float = 0.0
var RotnZ_Rad:float = 0.0

var ScalarX:float = 1.0
var ScalarY:float = 1.0
var ScalarZ:float = 1.0

var TranslateX:float = 0.0
var TranslateY:float = 0.0
var TranslateZ:float = 0.0

# Basis values in compact model matrix (in Transform Controls)
@onready var BASIS_X = $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisX
@onready var BASIS_Y = $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisY
@onready var BASIS_Z = $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisZ

# Result values for expanded model matrix
@onready var RESULT_XX = $MatrixExpandedBG.find_child("Result_XX")
@onready var RESULT_XY = $MatrixExpandedBG.find_child("Result_XY")
@onready var RESULT_XZ = $MatrixExpandedBG.find_child("Result_XZ")
@onready var RESULT_XW = $MatrixExpandedBG.find_child("Result_XW")

@onready var RESULT_YX = $MatrixExpandedBG.find_child("Result_YX")
@onready var RESULT_YY = $MatrixExpandedBG.find_child("Result_YY")
@onready var RESULT_YZ = $MatrixExpandedBG.find_child("Result_YZ")
@onready var RESULT_YW = $MatrixExpandedBG.find_child("Result_YW")

@onready var RESULT_ZX = $MatrixExpandedBG.find_child("Result_ZX")
@onready var RESULT_ZY = $MatrixExpandedBG.find_child("Result_ZY")
@onready var RESULT_ZZ = $MatrixExpandedBG.find_child("Result_ZZ")
@onready var RESULT_ZW = $MatrixExpandedBG.find_child("Result_ZW")
# Translations
@onready var RESULT_WX = $MatrixExpandedBG.find_child("Result_WX")
@onready var RESULT_WY = $MatrixExpandedBG.find_child("Result_WY")
@onready var RESULT_WZ = $MatrixExpandedBG.find_child("Result_WZ")
@onready var RESULT_WW = $MatrixExpandedBG.find_child("Result_WW")

@onready var DEMO_MODEL:MeshInstance3D = get_node("../DemoMesh")

## SIGNALS ##
# Both degrees and radians are given to avoid redundant conversion in other places
signal rotnX_changed(new_rotn_x_deg, new_rotn_x_rad)
signal rotnY_changed(new_rotn_y_deg, new_rotn_y_rad)
signal rotnZ_changed(new_rotn_z_deg, new_rotn_z_rad)

signal scalarX_changed(new_scalar_x)
signal scalarY_changed(new_scalar_y)
signal scalarZ_changed(new_scalar_z)
# DEV NOTE: to-be-implemented
signal translateX_changed(new_trans_x)
signal translateY_changed(new_trans_y)
signal translateZ_changed(new_trans_z)

signal x_rotn_info_toggled(state:bool)
signal y_rotn_info_toggled(state:bool)
signal z_rotn_info_toggled(state:bool)

signal x_basis_loc_info_toggled(state:bool)
signal y_basis_loc_info_toggled(state:bool)
signal z_basis_loc_info_toggled(state:bool)

signal spatial_planes_toggled(state:bool)
signal euler_gimbals_toggled(state:bool)
signal local_basis_vectors_toggled(state:bool)
signal world_grid_toggled(state:bool)
signal world_axes_toggled(state:bool)

func _ready() -> void:
    $TransformControlsBG/VBoxContainer/TextEntries/XEdit.text = str(RotnX_Deg)
    $TransformControlsBG/VBoxContainer/TextEntries/YEdit.text = str(RotnY_Deg)
    $TransformControlsBG/VBoxContainer/TextEntries/ZEdit.text = str(RotnZ_Deg)
    # Connect internal signals. These are mainly used to update the expanded matrix
    # display in a straightforward way
    rotnX_changed.connect(_on_rotnX_changed)
    rotnY_changed.connect(_on_rotnY_changed)
    rotnZ_changed.connect(_on_rotnZ_changed)
    
    scalarX_changed.connect(_on_scalarX_changed)
    scalarY_changed.connect(_on_scalarY_changed)
    scalarZ_changed.connect(_on_scalarZ_changed)
    
    translateX_changed.connect(_on_translate_x_changed)
    translateY_changed.connect(_on_translate_y_changed)
    translateZ_changed.connect(_on_translate_z_changed)

func _process(_delta: float) -> void:
    # Text overriding is skipped if user is currently editing
    # Rotations
    if !$TransformControlsBG/VBoxContainer/TextEntries/XEdit.is_editing():
        $TransformControlsBG/VBoxContainer/TextEntries/XEdit.text = str(RotnX_Deg)
    if !$TransformControlsBG/VBoxContainer/TextEntries/YEdit.is_editing():
        $TransformControlsBG/VBoxContainer/TextEntries/YEdit.text = str(RotnY_Deg)
    if !$TransformControlsBG/VBoxContainer/TextEntries/ZEdit.is_editing():
        $TransformControlsBG/VBoxContainer/TextEntries/ZEdit.text = str(RotnZ_Deg)
    # Scalars
    if !$TransformControlsBG/VBoxContainer/ScaleTextEntries/XScaleEdit.is_editing():
        $TransformControlsBG/VBoxContainer/ScaleTextEntries/XScaleEdit.text = str(ScalarX)
    if !$TransformControlsBG/VBoxContainer/ScaleTextEntries/YScaleEdit.is_editing():
        $TransformControlsBG/VBoxContainer/ScaleTextEntries/YScaleEdit.text = str(ScalarY)
    if !$TransformControlsBG/VBoxContainer/ScaleTextEntries/ZScaleEdit.is_editing():
        $TransformControlsBG/VBoxContainer/ScaleTextEntries/ZScaleEdit.text = str(ScalarZ)
    # Translations
    if !$TransformControlsBG/VBoxContainer/TranslateTextEntries/XTranslateEdit.is_editing():
        $TransformControlsBG/VBoxContainer/TranslateTextEntries/XTranslateEdit.text = str(TranslateX)
    if !$TransformControlsBG/VBoxContainer/TranslateTextEntries/YTranslateEdit.is_editing():
        $TransformControlsBG/VBoxContainer/TranslateTextEntries/YTranslateEdit.text = str(TranslateY)
    if !$TransformControlsBG/VBoxContainer/TranslateTextEntries/ZTranslateEdit.is_editing():
        $TransformControlsBG/VBoxContainer/TranslateTextEntries/ZTranslateEdit.text = str(TranslateZ)
    
    # Update X Basis
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisX/Xval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.x.x)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisX/Yval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.x.y)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisX/Zval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.x.z)
    # Update Y Basis
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisY/Xval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.y.x)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisY/Yval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.y.y)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisY/Zval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.y.z)
    # Update Z Basis
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisZ/Xval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.z.x)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisZ/Yval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.z.y)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisZ/Zval.text = \
        str("%.2f" % DEMO_MODEL.global_basis.z.z)
    # Update W Basis (Translations)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisW/Xval.text = \
        str("%.2f" % DEMO_MODEL.global_position.x)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisW/Yval.text = \
        str("%.2f" % DEMO_MODEL.global_position.y)
    $TransformControlsBG/VBoxContainer/Matrix/HBoxContainer/BasisW/Zval.text = \
        str("%.2f" % DEMO_MODEL.global_position.z)

func to_degrees(radians:float):
    return radians * 180.0 / PI

func to_radians(degrees:float):
    return degrees * PI / 180.0

## TEXT EDIT SIGNALS ##
## Rotation Text Edit
func _on_x_edit_text_changed(new_text: String) -> void:
    # Validate & update corresponding values
    if new_text.is_valid_float():
        RotnX_Deg = float(new_text)
        RotnX_Rad = to_radians(RotnX_Deg)
        $TransformControlsBG/VBoxContainer/Sliders/XSlider.value = RotnX_Deg
        # emit changed data for other nodes to use (mainly unit circles)
        rotnX_changed.emit(RotnX_Deg, RotnX_Rad)

func _on_y_edit_text_changed(new_text: String) -> void:
    # Validate & update corresponding values
    if new_text.is_valid_float():
        RotnY_Deg = float(new_text)
        RotnY_Rad = to_radians(RotnY_Deg)
        $TransformControlsBG/VBoxContainer/Sliders/YSlider.value = RotnY_Deg
        # emit changed data for other nodes to use (mainly unit circles)
        rotnY_changed.emit(RotnY_Deg, RotnY_Rad)

func _on_z_edit_text_changed(new_text: String) -> void:
    # Validate & update corresponding values
    if new_text.is_valid_float():
        RotnZ_Deg = float(new_text)
        RotnZ_Rad = to_radians(RotnZ_Deg)
        $TransformControlsBG/VBoxContainer/Sliders/ZSlider.value = RotnZ_Deg
        # emit changed data for other nodes to use (mainly unit circles)
        rotnZ_changed.emit(RotnZ_Deg, RotnZ_Rad)

## Scale Text Edit
func _on_x_scale_edit_text_changed(new_text: String) -> void:
    if new_text.is_valid_float():
        ScalarX = float(new_text)
        $TransformControlsBG/VBoxContainer/ScaleSliders/XScaleSlider.value = ScalarX
        scalarX_changed.emit(ScalarX)

func _on_y_scale_edit_text_changed(new_text: String) -> void:
    if new_text.is_valid_float():
        ScalarY = float(new_text)
        $TransformControlsBG/VBoxContainer/ScaleSliders/YScaleSlider.value = ScalarY
        scalarY_changed.emit(ScalarY)

func _on_z_scale_edit_text_changed(new_text: String) -> void:
    if new_text.is_valid_float():
        ScalarZ = float(new_text)
        $TransformControlsBG/VBoxContainer/ScaleSliders/ZScaleSlider.value = ScalarZ
        scalarZ_changed.emit(ScalarZ)

## Translate Text Edit
func _on_x_translate_edit_text_changed(new_text: String) -> void:
    if new_text.is_valid_float():
        TranslateX = float(new_text)
        $TransformControlsBG/VBoxContainer/TranslateSliders/XTranslateSlider.value = TranslateX
        translateX_changed.emit(TranslateX)
    
func _on_y_translate_edit_text_changed(new_text: String) -> void:
    if new_text.is_valid_float():
        TranslateY = float(new_text)
        $TransformControlsBG/VBoxContainer/TranslateSliders/YTranslateSlider.value = TranslateY
        translateY_changed.emit(TranslateY)

func _on_z_translate_edit_text_changed(new_text: String) -> void:
    if new_text.is_valid_float():
        TranslateZ = float(new_text)
        $TransformControlsBG/VBoxContainer/TranslateSliders/ZTranslateSlider.value = TranslateZ
        translateZ_changed.emit(TranslateZ)

## SLIDER SIGNALS ##
## Rotation Sliders
func _on_x_slider_value_changed(value: float) -> void:
    RotnX_Deg = value
    RotnX_Rad = to_radians(RotnX_Deg)
    rotnX_changed.emit(RotnX_Deg, RotnX_Rad)

func _on_y_slider_value_changed(value: float) -> void:
    RotnY_Deg = value
    RotnY_Rad = to_radians(RotnY_Deg)
    rotnY_changed.emit(RotnY_Deg, RotnY_Rad)

func _on_z_slider_value_changed(value: float) -> void:
    RotnZ_Deg = value
    RotnZ_Rad = to_radians(RotnZ_Deg)
    rotnZ_changed.emit(RotnZ_Deg, RotnZ_Rad)

## Scale Sliders
func _on_x_scale_slider_value_changed(value: float) -> void:
    ScalarX = value
    scalarX_changed.emit(ScalarX)

func _on_y_scale_slider_value_changed(value: float) -> void:
    ScalarY = value
    scalarY_changed.emit(ScalarY)

func _on_z_scale_slider_value_changed(value: float) -> void:
    ScalarZ = value
    scalarZ_changed.emit(ScalarZ)

## Translation Sliders
func _on_x_translate_slider_value_changed(value: float) -> void:
    TranslateX = value
    translateX_changed.emit(TranslateX)

func _on_y_translate_slider_value_changed(value: float) -> void:
    TranslateY = value
    translateY_changed.emit(TranslateY)

func _on_z_translate_slider_value_changed(value: float) -> void:
    TranslateZ = value
    translateZ_changed.emit(TranslateZ)
# Camera refocus. Useful if the model flies out of view when translating
func _on_refocus_camera_button_pressed() -> void:
    pass # Replace with function body.

## CHECKBOX SIGNALS ##
## ROTATION INFO
func _on_hide_x_rotn_info_button_up() -> void:
    var checkbox = find_child("HideXRotnInfo", true)
    var state:bool = checkbox.button_pressed
    #print("TransformWindow: X rotn info toggled")
    x_rotn_info_toggled.emit(state)

func _on_hide_y_rotn_info_button_up() -> void:
    var checkbox = find_child("HideYRotnInfo", true)
    var state:bool = checkbox.button_pressed
    #print("TransformWindow: Y rotn info toggled")
    y_rotn_info_toggled.emit(state)

func _on_hide_z_rotn_info_button_up() -> void:
    var checkbox = find_child("HideZRotnInfo", true)
    var state:bool = checkbox.button_pressed
    #print("TransformWindow: Z rotn info toggled")
    z_rotn_info_toggled.emit(state)

## BASIS LOCATION INFO
func _on_hide_x_loc_info_button_up() -> void:
    var checkbox = find_child("HideXLocInfo", true)
    var state:bool = checkbox.button_pressed
    x_basis_loc_info_toggled.emit(state)

func _on_hide_y_loc_info_button_up() -> void:
    var checkbox = find_child("HideYLocInfo", true)
    var state:bool = checkbox.button_pressed
    y_basis_loc_info_toggled.emit(state)

func _on_hide_z_loc_info_button_up() -> void:
    var checkbox = find_child("HideZLocInfo", true)
    var state:bool = checkbox.button_pressed
    z_basis_loc_info_toggled.emit(state)

# Show/Hide Expanded Matrix
func _on_show_expanded_matrix_button_up() -> void:
    var checkbox = find_child("ShowExpandedMatrix")
    var ExpMatr = find_child("MatrixExpandedBG", true)
    ExpMatr.visible = checkbox.button_pressed

# Show/Hide Spatial Planes
func _on_show_spatial_planes_button_up() -> void:
    var checkbox = find_child("ShowSpatialPlanes")
    var state:bool = checkbox.button_pressed
    spatial_planes_toggled.emit(state)

# Show/Hide Euler Gimbals (unit circles)
func _on_show_euler_gimbals_button_up() -> void:
    var checkbox = find_child("ShowEulerGimbals")
    var state:bool = checkbox.button_pressed
    euler_gimbals_toggled.emit(state)

# Show/Hide model's local basis vectors
func _on_show_local_basis_vectors_button_up() -> void:
    var checkbox = find_child("ShowLocalBasisVectors")
    var state:bool = checkbox.button_pressed
    local_basis_vectors_toggled.emit(state)

# Show/Hide world grid
func _on_show_world_grid_button_up() -> void:
    var checkbox = find_child("ShowWorldGrid")
    var state:bool = checkbox.button_pressed
    world_grid_toggled.emit(state)

# Show/Hide world axes
func _on_show_world_axes_button_up() -> void:
    var checkbox = find_child("ShowWorldAxes")
    var state:bool = checkbox.button_pressed
    world_axes_toggled.emit(state)

## EXPANDED COMPOSITION MATRIX UPDATES ##
# corresponding signals pass arguments, but no need to use them here since these
# functions have direct local access to the desired data
func _on_rotnX_changed(_rotnX_deg, _rotnX_rad):
    var xAngleLabels = $MatrixExpandedBG.find_children("X-Angle*", "Label", true)
    for label in xAngleLabels:
        label.text = str("%.2f" % RotnX_Deg)
    update_expanded_rotation_scale_results()

func _on_rotnY_changed(_rotnX_deg, _rotnX_rad):
    var yAngleLabels = $MatrixExpandedBG.find_children("Y-Angle*", "Label", true)
    for label in yAngleLabels:
        label.text = str("%.2f" % RotnY_Deg)
    update_expanded_rotation_scale_results()

func _on_rotnZ_changed(_rotnX_deg, _rotnX_rad):
    var zAngleLabels = $MatrixExpandedBG.find_children("Z-Angle*", "Label", true)
    for label in zAngleLabels:
        label.text = str("%.2f" % RotnZ_Deg)
    update_expanded_rotation_scale_results()

func _on_scalarX_changed(_scalar_x):
    var xScalarLabels = $MatrixExpandedBG.find_children("XScalar", "Label", true)
    for label in xScalarLabels:
        label.text = str("%.2f" % ScalarX)
    update_expanded_rotation_scale_results()

func _on_scalarY_changed(_scalar_y):
    var yScalarLabels = $MatrixExpandedBG.find_children("YScalar", "Label", true)
    for label in yScalarLabels:
        label.text = str("%.2f" % ScalarY)
    update_expanded_rotation_scale_results()

func _on_scalarZ_changed(_scalar_z):
    var zScalarLabels = $MatrixExpandedBG.find_children("ZScalar", "Label", true)
    for label in zScalarLabels:
        label.text = str("%.2f" % ScalarZ)
    update_expanded_rotation_scale_results()

func _on_translate_x_changed(_translate_x):
    var translateXLabel = $MatrixExpandedBG.find_child("Result_WX", true)
    translateXLabel.text = str("%.2f" % TranslateX)
    
func _on_translate_y_changed(_translate_y):
    var translateYLabel = $MatrixExpandedBG.find_child("Result_WY", true)
    translateYLabel.text = str("%.2f" % TranslateY)
    
func _on_translate_z_changed(_translate_z):
    var translateZLabel = $MatrixExpandedBG.find_child("Result_WZ", true)
    translateZLabel.text = str("%.2f" % TranslateZ)

# Recalculate expanded matrix result values. Unlike the compact matrix in the Transform Controls,
# these values are calculated directly from the displayed equations.
func update_expanded_rotation_scale_results():
    RESULT_XX.text = str("%.2f" % (cos(RotnY_Rad)*cos(RotnZ_Rad) * ScalarX))
    RESULT_XY.text = str("%.2f" % ((cos(RotnX_Rad)*sin(RotnZ_Rad) + sin(RotnX_Rad)*sin(RotnY_Rad)*cos(RotnZ_Rad)) * ScalarX))
    RESULT_XZ.text = str("%.2f" % ((sin(RotnX_Rad)*sin(RotnZ_Rad) - cos(RotnX_Rad)*sin(RotnY_Rad)*cos(RotnZ_Rad)) * ScalarX))
    #RESULT_XW.text = str()
    
    RESULT_YX.text = str("%.2f" % ((-1*cos(RotnY_Rad)*sin(RotnZ_Rad)) * ScalarY))
    RESULT_YY.text = str("%.2f" % ((cos(RotnX_Rad)*cos(RotnZ_Rad) - sin(RotnX_Rad)*sin(RotnY_Rad)*sin(RotnZ_Rad)) * ScalarY))
    RESULT_YZ.text = str("%.2f" % ((sin(RotnX_Rad)*cos(RotnZ_Rad) + cos(RotnX_Rad)*sin(RotnY_Rad)*sin(RotnZ_Rad)) * ScalarY))
    #RESULT_YW.text = str()
    
    RESULT_ZX.text = str("%.2f" % (sin(RotnY_Rad) * ScalarZ))
    RESULT_ZY.text = str("%.2f" % (-1*sin(RotnX_Rad)*cos(RotnY_Rad) * ScalarZ))
    RESULT_ZZ.text = str("%.2f" % (cos(RotnX_Rad)*cos(RotnY_Rad) * ScalarZ))
    #RESULT_ZW.text = str()
    
    # DEV NOTE: will likely separate translation value updates into dedicated function, 
    #           since rotation/scale changes do not affect them
    #RESULT_WX.text = str()
    #RESULT_WY.text = str()
    #RESULT_WZ.text = str()
    #RESULT_WW.text = str()
