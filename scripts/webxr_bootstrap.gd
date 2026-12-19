extends Node3D

@onready var vr_button: Button = $HUD/Control/EnterVRButton
@onready var fps_label: Label = $HUD/Control/FPSLabel
@onready var fps_label_3d: Label3D = $XROrigin3D/XRCamera3D/FPSLabel3D
@onready var status_label: Label = $HUD/Control/StatusLabel

var xr_interface: XRInterface
var webxr_session_active := false

func _ready() -> void:
	vr_button.pressed.connect(_on_enter_vr_pressed)
	status_label.text = "Modo ventana"

	xr_interface = XRServer.find_interface("WebXR")
	if xr_interface:
		xr_interface.session_supported.connect(_on_session_supported)
		xr_interface.session_started.connect(_on_session_started)
		xr_interface.session_ended.connect(_on_session_ended)
		xr_interface.session_failed.connect(_on_session_failed)

		_set_if_exists(xr_interface, "session_mode", "immersive-vr")
		_set_if_exists(xr_interface, "requested_reference_space_types", "local-floor, local")
		_set_if_exists(xr_interface, "required_features", "local-floor")
		_set_if_exists(xr_interface, "optional_features", "bounded-floor")

		if xr_interface.has_method("is_session_supported"):
			xr_interface.is_session_supported("immersive-vr")
	else:
		status_label.text = "WebXR no disponible (modo ventana)"

func _set_if_exists(obj: Object, prop: String, value: Variant) -> void:
	for p in obj.get_property_list():
		if p.name == prop:
			obj.set(prop, value)
			return

func _process(_delta: float) -> void:
	var fps := Performance.get_monitor(Performance.TIME_FPS)
	var text := "FPS: %.0f" % fps
	fps_label.text = text
	fps_label_3d.text = text

func _on_enter_vr_pressed() -> void:
	if not xr_interface:
		status_label.text = "Error: interfaz WebXR no encontrada"
		return
	if webxr_session_active:
		return
	vr_button.disabled = true
	status_label.text = "Iniciando WebXR..."
	if not xr_interface.initialize():
		vr_button.disabled = false
		status_label.text = "Error al iniciar WebXR (usa HTTPS y gesto)"

func _on_session_supported(session_mode: String, supported: bool) -> void:
	if session_mode == "immersive-vr":
		vr_button.visible = supported
		if not supported:
			status_label.text = "VR no soportada aqui (modo ventana)"

func _on_session_started() -> void:
	webxr_session_active = true
	vr_button.visible = false
	status_label.text = "En RV"
	get_viewport().use_xr = true

func _on_session_ended() -> void:
	webxr_session_active = false
	get_viewport().use_xr = false
	vr_button.visible = true
	vr_button.disabled = false
	status_label.text = "Sesion RV finalizada"

func _on_session_failed(message: String="") -> void:
	webxr_session_active = false
	get_viewport().use_xr = false
	vr_button.visible = true
	vr_button.disabled = false
	status_label.text = "Fallo WebXR" if message.is_empty() else "Fallo WebXR: %s" % message