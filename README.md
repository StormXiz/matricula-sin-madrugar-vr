# Matrícula sin madrugar · escena VR (Godot + WebXR)

La fila de carros frente al centro de revisión vehicular de Loja a las 03:00; el centro abre a las 07:30.
Proyecto SRV, Grupo 4: Ángel Paladines, Eduardo Pardo y James Romero. Contexto y datos: proyecto de Big Data MATRICULACION-LOJA.

**Escena publicada:** https://stormxiz.github.io/matricula-sin-madrugar-vr/

## Controles

| Acción | Teclado | Pantalla | Quest |
|---|---|---|---|
| Cantidad de carros (6 / 40 / 200) | C | botón Carros | gatillo |
| Sombras sí/no | S | botón Sombras | botón de agarre |
| Luces extra sí/no | L | botón Luces | no disponible |
| Mirar alrededor | arrastrar el mouse | arrastrar el dedo | mover la cabeza |

El botón **Entrar en RV** aparece solo si el navegador soporta WebXR `immersive-vr`.
El contador muestra los FPS y los segundos que tardó en cargar. Dentro del visor los FPS salen arriba, al centro.

## Carpetas

- `escenas/`: `principal.tscn` (escena principal), `auto.tscn` y `poste.tscn` (escenas reutilizables)
- `scripts/`: código GDScript
- `modelos/`, `texturas/`: recursos
- `docs/`: exportación web que sirve GitHub Pages
- `version_aframe/`: primera versión de la escena, hecha en A-Frame

## Quién hizo qué

Trabajamos los tres en conjunto, sin dividir las partes: Ángel Paladines, Eduardo Pardo y James Romero participamos en el proyecto y la exportación, en la publicación en GitHub y en las pruebas.

## Publicar un cambio

1. Abrir el proyecto en Godot 4.8 y guardar el cambio.
2. Project > Export > Web > Export Project, con Export With Debug activado, a `build/web/index.html`.
3. Copiar el contenido de `build/web/` a `docs/`.
4. Commit y push a `main`. GitHub Pages se actualiza en uno o dos minutos.
