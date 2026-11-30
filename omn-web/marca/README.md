# Marca OMN Hub · logo oficial

**Fijado el 30-11-2026:** azul cálido `#314a9b` con puntos de **oro rosa**. Usar siempre este. No usar otras versiones.

## Qué archivo usar

| Archivo | Para qué |
|---|---|
| `logo-omn-3d-frente-grande.png` | Logo de frente, fondo transparente, máxima calidad. Imprenta, presentaciones |
| `logo-omn-3d-frente-1200.webp` · `-600.webp` | Logo de frente para la web (ligero) |
| `logo-omn-3d-frente-1200.png` · `-600.png` | Igual, en PNG para programas que no admiten WebP |
| `logo-omn-3d-perfil-*` | Logo un poco girado, con más relieve |
| `icono-omn-512.png` · `-192.png` | Icono de la web (pestaña del navegador, móvil) |
| `logo-omn-loop-transparente.webm` | Logo animado en bucle **sin fondo**, para ponerlo encima de cualquier fondo de la web |
| `logo-omn-loop.mp4` | Logo animado en bucle (5 s) con fondo blanco cálido |
| `logo-omn-loop-15s.mp4` | Igual, 15 s: historias de Instagram, intro de YouTube |
| `logo-omn-loop.gif` | Correos y WhatsApp |
| `logo-omn-3d.glb` | Archivo 3D: Spline, Framer, WordPress con model-viewer, gafas Meta Quest |
| `colores-omn.css` | Colores oficiales para la web |

## En WordPress + Elementor

Logo animado (widget **HTML**):
```html
<video autoplay muted loop playsinline style="width:100%;max-width:520px;height:auto" aria-label="Logo de OMN Hub">
  <source src="/wp-content/uploads/logo-omn-loop-transparente.webm" type="video/webm">
  <source src="/wp-content/uploads/logo-omn-loop.mp4" type="video/mp4">
</video>
```

Logo en 3D que se puede girar (widget **HTML**):
```html
<script type="module" src="https://unpkg.com/@google/model-viewer@3.5.0/dist/model-viewer.min.js"></script>
<model-viewer src="/wp-content/uploads/logo-omn-3d.glb" alt="Logo de OMN Hub en 3D"
  camera-controls auto-rotate ar style="width:100%;height:480px;background:transparent"></model-viewer>
```

Nota: Safari en iPhone no muestra la transparencia del WebM; ahí se ve el MP4 con fondo blanco cálido.
