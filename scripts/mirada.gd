extends XRCamera3D
## Fuera del visor, arrastrar con el mouse o el dedo gira la cámara.

const SENSIBILIDAD := 0.004


func _unhandled_input(evento: InputEvent) -> void:
	if get_viewport().use_xr:
		return
	if evento is InputEventMouseMotion and evento.button_mask & MOUSE_BUTTON_MASK_LEFT:
		rotation.y += evento.relative.x * SENSIBILIDAD
		rotation.x = clampf(rotation.x + evento.relative.y * SENSIBILIDAD, -1.2, 1.2)
