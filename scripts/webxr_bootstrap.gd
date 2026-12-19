extends Node3D

@onready var vr_button: Button = get_node_or_null("HUD/Control/EnterVRButton")
@onready var fps_label: Label = get_node_or_null("HUD/Control/FPSLabel")
@onready var fps_label_3d: Label3D = get_node_or_null("XROrigin3D/XRCamera3D/FPSLabel3D")
@onready var status_label: Label = get_node_or_null("HUD/Control/StatusLabel")

var xr_interface: XRInterface
var webxr_session_active := false

func _ready() -> void:
	if status_label:
		status_label.text = "Modo ventana"
	if vr_button:
		vr_button.pressed.connect(_on_enter_vr_pressed)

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
	elif status_label:
		status_label.text = "WebXR no disponible (modo ventana)"

func _set_if_exists(obj: Object, prop: String, value: Variant) -> void:
	for p in obj.get_property_list():
		if p.name == prop:
			obj.set(prop, value)
			return

func _process(_delta: float) -> void:
	var text := "FPS: %.0f" % Performance.get_monitor(Performance.TIME_FPS)
	if fps_label:
		fps_label.text = text
	if fps_label_3d:
		fps_label_3d.text = text

func _on_enter_vr_pressed() -> void:
	if not xr_interface:
		if status_label:
			status_label.text = "Error: interfaz WebXR no encontrada"
		return
	if webxr_session_active:
		return
	if vr_button:
		vr_button.disabled = true
	if status_label:
		status_label.text = "Iniciando WebXR..."
	if not xr_interface.initialize():
		if vr_button:
			vr_button.disabled = false
		if status_label:
			status_label.text = "Error al iniciar WebXR (usa HTTPS y gesto)"

func _on_session_supported(session_mode: String, supported: bool) -> void:
	if session_mode == "immersive-vr":
		if vr_button:
			vr_button.visible = supported
		if not supported and status_label:
			status_label.text = "VR no soportada aqui (modo ventana)"

func _on_session_started() -> void:
	webxr_session_active = true
	if vr_button:
		vr_button.visible = false
	if status_label:
		status_label.text = "En RV"
	get_viewport().use_xr = true

func _on_session_ended() -> void:
	webxr_session_active = false
	get_viewport().use_xr = false
	if vr_button:
		vr_button.visible = true
		vr_button.disabled = false
	if status_label:
		status_label.text = "Sesion RV finalizada"

func _on_session_failed(message: String = "") -> void:
	webxr_session_active = false
	get_viewport().use_xr = false
	if vr_button:
		vr_button.visible = true
		vr_button.disabled = false
	if status_label:
		status_label.text = "Fallo WebXR" if message.is_empty() else "Fallo WebXR: %s" % message