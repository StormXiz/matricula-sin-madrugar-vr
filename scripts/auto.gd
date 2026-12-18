extends Node3D
## Un carro de la fila. El color se elige desde fila.gd o en el Inspector.

@export var color := Color("c0392b"):
	set(valor):
		color = valor
		if is_node_ready():
			_pintar()

# Un material por color, compartido entre todos los carros.
static var _materiales := {}

@onready var carroceria: MeshInstance3D = $Carroceria


func _ready() -> void:
	_pintar()


func _pintar() -> void:
	if not _materiales.has(color):
		var material := StandardMaterial3D.new()
		material.albedo_color = color
		material.roughness = 0.6
		_materiales[color] = material
	carroceria.material_override = _materiales[color]
