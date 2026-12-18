extends Node3D
## Arma la fila instanciando la escena reutilizable auto.tscn.

const AUTO := preload("res://escenas/auto.tscn")
const NIVELES := [6, 40, 200]
const COLORES := [
	Color("c0392b"), Color("2980b9"), Color("27ae60"), Color("f1c40f"),
	Color("ecf0f1"), Color("7f8c8d"), Color("8e44ad"), Color("e67e22"),
]

var nivel := 1


func _ready() -> void:
	dibujar()


func cantidad() -> int:
	return NIVELES[nivel]


func siguiente_nivel() -> void:
	nivel = (nivel + 1) % NIVELES.size()
	dibujar()


func dibujar() -> void:
	for carro in get_children():
		carro.queue_free()
	var columnas := 16 if cantidad() > 40 else 4
	for i in cantidad():
		var columna := i % columnas
		var hilera := floori(float(i) / columnas)
		var carro := AUTO.instantiate()
		carro.color = COLORES[i % COLORES.size()]
		carro.position = Vector3(
			(columna - (columnas - 1) / 2.0) * 2.6 + sin(i * 7) * 0.15,
			0.0,
			-10.0 + hilera * 5.2)
		add_child(carro)
