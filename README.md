# Proyecto SRV - GPE S8 (Grupo 5)

## Integrantes y reparto del trabajo
- **Jhandry David Becerra Lima**: Pruebas en dispositivos, registro de métricas (FPS/observaciones) y apoyo en documentación.
- **Kevin Andres Suarez Armijos**: Gestión de GitHub/Pages, resolución de dominio/HTTPS, exportación Web y entrega del PDF.
- **Luis Eduardo Ramirez Romero**: Organización del proyecto en Godot, escena reutilizable, HUD/FPS y script WebXR.

## Enlaces
- **GitHub Pages (HTTPS):** https://kesuarezar.github.io/proyecto-srv-g5/
- **Repositorio:** https://github.com/KeSuarezAr/proyecto-srv-g5

## Convenciones del proyecto
- Carpetas en minúsculas, sin espacios ni tildes: `escenas/`, `scripts/`, `modelos/`, `texturas/` y `docs/`.
- `.gitignore` excluye `.godot/` y `build/`; sin rutas absolutas (`C:/Users/...`) en escenas.
- Escena principal: `escenas/main.tscn` con objeto repetido instanciado como escena reutilizable.
- Renderizador: **Compatibility**, con `xr/shaders/enabled` activado.

## Exportación y publicación
1. **Project -> Export -> Add -> Web** (Godot 4.8 estándar, sin .NET).
2. **Thread Support** desactivado y **Export With Debug** activado; exportar a `build/web/index.html`.
3. Copiar `build/web/*` a `docs/` y crear `docs/.nojekyll`.
4. En GitHub: **Settings -> Pages -> Source: Deploy from a branch -> Branch: main, Folder: /docs**.

## Pruebas realizadas (resumen)
- **PC (Firefox):** 144 FPS, modo ventana, sin soporte VR inmersivo.
- **Celular:** 60 FPS, contador visible, sin soporte VR inmersivo.
- **Meta Quest:** Pendiente / sin visor disponible en la prueba de cierre.
