Haz el ESTUDIO DE MERCADO de {{negocio}} y actualiza su Centro de Operaciones (slug {{slug_dashboard}}). Escribe todo en español claro. Sigue `~/.claude/skills/centro-operaciones-setter/references/estudio-mercado.md` (leyes, fuentes, análisis y qué escribir) y lee `metodo-ideas-ganadoras.md` y `metodo-estudio-mercado.md`.

NEGOCIO: {{resumen_negocio}} · Público: {{resumen_publico}} · Zona: {{zona}}

NICHOS (id · nombre · frecuencia · ángulo)
{{nichos}}
Hoy estudia solo los nichos a los que les toca según su frecuencia; a los demás no los toques.

PALABRAS CLAVE Y CUENTAS QUE FUNCIONAN (actualiza esta lista en perfil.md cuando encuentres cuentas nuevas o veas que una ya no existe)
{{cuentas_por_nicho}}

LEYES
1. Mínimo 15 videos analizados por nicho con analizar_video.py; al terminar, borra video.mp4, audio.wav, frames/ y hojas/.
2. Mínimo 4 creadores distintos por nicho (no más de 6 videos por creador).
3. Ganadores: más de {{umbral_vistas}} vistas y menos de 3 meses; si no alcanza, completa con "filtro":"relajado" y dilo. Nunca inventes cifras.
4. Temporalidad: videos de los últimos 3 días, comparados con la mediana de su cuenta.
5. Sin servicios de pago, sin CAPTCHAs, sin cookies del navegador sin permiso. Descarga solo para analizar.

ANÁLISIS
& "$env:USERPROFILE\.claude\tools\video-analisis\Scripts\python.exe" -W ignore "$env:USERPROFILE\.claude\skills\centro-operaciones-setter\scripts\analizar_video.py" "<url>" "{{carpeta}}\estudios\diario\<YYYY-MM-DD>\<nicho>\<nn-cuenta>" --sin-shazam --modelo base
(En Mac o Linux: ~/.claude/tools/video-analisis/bin/python y la misma ruta del script.) En primer plano, de 4 en 4.

ESCRIBIR
- Informe {{carpeta}}\estudios\diario\<YYYY-MM-DD>.md.
- Dashboard: temas/<nicho>-01..10, patrones/<nicho> (con temporalidad) y meta/temas, leyendo versiones antes y escribiendo con ifVersion. No toques clientes, citas, tareas, leads ni config.
Al terminar, resume en 5 líneas: la fórmula ganadora de cada nicho, la alerta de temporalidad, videos y creadores por nicho, qué fuente falló y cuánto espacio se liberó.
