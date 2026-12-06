class_name ViewportCam extends Camera3D

const MODEL_OFFSET:Vector3 = Vector3(1.7, 1.3, 1.7)

@onready var TransformWindow:TransformUI = get_node("/root/SceneRoot/TransformWindow")
@onready var RefocusButton:Button = TransformWindow.find_child("RefocusCameraButton", true)

var LerpInProgress:bool = false
var LerpStartLocation:Vector3
var LerpEndLocation:Vector3
# End Loc - Start Loc
var LerpVector:Vector3
var LerpSpeedSeconds:float = 0.5
var LerpCumulativeDelta:float = 0.0

func _ready() -> void:
    RefocusButton.pressed.connect(_on_refocus_button_pressed)

func _process(delta: float) -> void:
    if LerpInProgress:
        lerp_step(delta)

func lerp_step(delta: float) -> void:
    self.global_position += (LerpVector * (delta/LerpSpeedSeconds))
    LerpCumulativeDelta += delta
    if LerpCumulativeDelta >= LerpSpeedSeconds:
        LerpInProgress = false
        LerpCumulativeDelta = 0.0

func _on_refocus_button_pressed():
    LerpStartLocation = self.global_position
    LerpEndLocation.x = TransformWindow.TranslateX + MODEL_OFFSET.x
    LerpEndLocation.y = TransformWindow.TranslateY + MODEL_OFFSET.y
    LerpEndLocation.z = TransformWindow.TranslateZ + MODEL_OFFSET.z
    # Skip lerp entirely if there's no meaningful change in model's location
    if LerpStartLocation.is_equal_approx(LerpEndLocation): return
    LerpVector = LerpEndLocation - LerpStartLocation
    LerpInProgress = true
