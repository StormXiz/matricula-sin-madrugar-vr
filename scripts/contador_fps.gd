extends Node
## Contador de rendimiento: un Label en pantalla y un Label3D dentro del visor.

@export var etiqueta_pantalla: Label
@export var etiqueta_visor: Label3D

var _espera := 0.0
var _carga := ""


func _ready() -> void:
	if OS.has_feature("web"):
		# Tiempo desde que se abrió la página hasta que arrancó la escena.
		var ms: float = JavaScriptBridge.eval("performance.now()")
		_carga = " · carga %.1f s" % (ms / 1000.0)
		# En celulares con pantalla densa agranda los textos y botones.
		get_window().content_scale_factor = DisplayServer.screen_get_scale()


func _process(delta: float) -> void:
	_espera -= delta
	if _espera > 0.0:
		return
	_espera = 0.5
	var fps := Engine.get_frames_per_second()
	etiqueta_pantalla.text = "%d FPS%s" % [fps, _carga]
	etiqueta_visor.text = "%d FPS" % fps
	etiqueta_visor.visible = get_viewport().use_xr
