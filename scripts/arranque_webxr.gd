extends Node
## Arranque de WebXR: muestra "Entrar en RV" solo si el navegador lo soporta.

const ALTURA_OJOS := 1.6

@export var boton: Button
@export var aviso: Label
@export var usuario: XROrigin3D

var webxr: WebXRInterface


func _ready() -> void:
	boton.hide()
	boton.pressed.connect(_entrar)
	webxr = XRServer.find_interface("WebXR") as WebXRInterface
	if webxr == null:
		aviso.text = "RV: solo en la versión web"
		return
	webxr.session_supported.connect(_sesion_soportada)
	webxr.session_started.connect(_sesion_iniciada)
	webxr.session_ended.connect(_sesion_terminada)
	webxr.session_failed.connect(_sesion_fallida)
	aviso.text = "RV: no disponible en este navegador"
	# La respuesta llega después, por la señal session_supported.
	webxr.is_session_supported("immersive-vr")


func _sesion_soportada(modo: String, soportada: bool) -> void:
	if modo == "immersive-vr" and soportada:
		boton.show()
		aviso.text = "RV: disponible"


func _entrar() -> void:
	webxr.session_mode = "immersive-vr"
	webxr.requested_reference_space_types = "local-floor, local"
	webxr.required_features = "local"
	webxr.optional_features = "local-floor"
	if not webxr.initialize():
		aviso.text = "RV: no se pudo iniciar"


func _sesion_iniciada() -> void:
	# Con "local" el visor no conoce el piso: subimos al usuario a mano.
	usuario.position.y = 0.0 if webxr.reference_space_type == "local-floor" else ALTURA_OJOS
	get_viewport().use_xr = true
	boton.hide()
	aviso.text = "RV: sesión activa"


func _sesion_terminada() -> void:
	# Al salir, Godot deja el búfer en dos vistas (una por ojo) y la pantalla
	# se congela con el error "view_count". Recargar la página lo deja limpio.
	JavaScriptBridge.eval("location.reload()")


func _sesion_fallida(mensaje: String) -> void:
	aviso.text = "RV: falló (%s)" % mensaje
