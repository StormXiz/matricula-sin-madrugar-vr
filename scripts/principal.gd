extends Node3D
## Controles de la escena: teclado, botones de pantalla y mandos del Quest.

@onready var fila: Node3D = $Fila
@onready var luna: DirectionalLight3D = $Luna
@onready var postes: Node3D = $Postes
@onready var estado: Label = $Pantalla/Panel/Textos/Estado


func _ready() -> void:
	$Pantalla/Botones/Carros.pressed.connect(cambiar_carros)
	$Pantalla/Botones/Sombras.pressed.connect(cambiar_sombras)
	$Pantalla/Botones/Luces.pressed.connect(cambiar_luces)
	$Usuario/ManoIzquierda.button_pressed.connect(_boton_mando)
	$Usuario/ManoDerecha.button_pressed.connect(_boton_mando)
	_mostrar_estado()


func _unhandled_key_input(evento: InputEvent) -> void:
	if not evento.pressed or evento.echo:
		return
	match evento.keycode:
		KEY_C: cambiar_carros()
		KEY_S: cambiar_sombras()
		KEY_L: cambiar_luces()


func _boton_mando(nombre: String) -> void:
	match nombre:
		"trigger_click": cambiar_carros()
		"grip_click": cambiar_sombras()


func cambiar_carros() -> void:
	fila.siguiente_nivel()
	_mostrar_estado()


func cambiar_sombras() -> void:
	luna.shadow_enabled = not luna.shadow_enabled
	# En Compatibility una luz con sombra se suma en otra pasada y sale más clara.
	luna.light_energy = 1.0 if luna.shadow_enabled else 2.2
	_mostrar_estado()


func cambiar_luces() -> void:
	postes.visible = not postes.visible
	_mostrar_estado()


func _mostrar_estado() -> void:
	estado.text = "%d carros · sombras %s · luces extra %s" % [
		fila.cantidad(),
		"sí" if luna.shadow_enabled else "no",
		"sí" if postes.visible else "no"]
