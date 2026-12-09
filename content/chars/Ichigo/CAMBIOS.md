# Cambios

- Carpeta `-` renombrada a `data`, `Hit Spark Manager.cns` a `HitSparkManager.cns` y el .def a `Ichigo.def` (sin espacios ni símbolos, para el selector y el online).
- Se quitaron unas 880.000 líneas de relleno (`&cls`) que traían los archivos de texto (.def, .cns, .cmd): no hacían nada y alargaban la carga (12 MB de texto menos). Contenido real sin tocar.
- `.def`: nombre visible `Ichigo Kurosaki`; se comentaron `movelist` y `pal1`, que apuntaban a archivos que el paquete no trae.
- Archivos ya comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG recomprimido sin pérdida, sonidos a Ogg Vorbis). Se guardan así también porque el `.snd` original de Vegito (103 MB) superaba el límite de 100 MB de GitHub.
