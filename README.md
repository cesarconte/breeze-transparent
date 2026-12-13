# Breeze Transparent (KDE Plasma 6)

Variante del tema de escritorio **Breeze** (`breeze-transparent` / «Breeze Transparent» / «Brisa transparente») para KDE Plasma 6 que mantiene intactos todos los componentes, iconos, diálogos y el esquema de colores dinámico de Breeze oficial, cambiando únicamente el fondo de los paneles para que sea **100 % transparente**.

## Arquitectura técnica

- **Herencia directa de Breeze (`fallbackTheme: "default"`):** al no incluir un archivo `colors` propio ni sobrescribir otros SVG, el tema hereda todo Breeze oficial y sigue automáticamente el esquema de colores elegido en Preferencias del sistema (p. ej. Breeze Dark o Breeze Light).
- **Fondo de panel transparente:** en las cuatro variantes de `panel-background.svgz` (`widgets/`, `translucent/widgets/`, `solid/widgets/` y `opaque/widgets/`), los elementos visuales (`top`, `bottom`, `left`, `right`, `center`, esquinas y `thick-center`) usan `opacity:0;fill:none` conservando las métricas y márgenes originales de Breeze.
- **Sin desenfoque ni contraste residual tras el panel:** `plasmarc` configura `[AdaptiveTransparency] enabled=true`, `[BlurBehindEffect] enabled=false` y `[ContrastEffect] enabled=false` para que KWin no pinte un rectángulo translúcido ni difuminado detrás del panel.
- **Máscaras `mask-*` sólidas preservadas (clave en Wayland):** a diferencia de otros temas transparentes que eliminan los elementos `mask-*`, aquí se conservan los 9 elementos `mask-*` estándar de Breeze (`mask-top`, `mask-center`, `mask-bottom`, `mask-left`, `mask-right`, `mask-topleft`, `mask-topright`, `mask-bottomright`, `mask-bottomleft`) con relleno sólido. Así `KSvg::FrameSvgItem::mask()` devuelve siempre una `QRegion` no vacía y emite `panelMaskChanged()` cuando el panel cambia de tamaño (arranque, paneles `FitContent` o paneles flotantes), evitando que `PanelView` deje desactualizada la región de entrada Wayland (`wl_surface.set_input_region`) en KWin y provoques zonas sin hover ni clic.

## Estructura

```text
breeze-transparent/
├── LICENSE
├── README.md
├── install.sh
├── uninstall.sh
└── theme/
    └── breeze-transparent/
        ├── metadata.json
        ├── plasmarc
        ├── opaque/widgets/panel-background.svgz
        ├── solid/widgets/panel-background.svgz
        ├── translucent/widgets/panel-background.svgz
        └── widgets/panel-background.svgz
```

## Instalación

```bash
./install.sh
```

Copia el tema en `~/.local/share/plasma/desktoptheme/breeze-transparent`, lo selecciona en `~/.config/plasmarc`, limpia su caché y reinicia `plasma-plasmashell.service`.

## Desinstalación

```bash
./uninstall.sh
```

Restaura el tema `default` (Breeze), elimina los archivos instalados y su caché, y reinicia `plasma-plasmashell.service`.

## Licencia

LGPL-2.1-or-later (ver [LICENSE](LICENSE)).
