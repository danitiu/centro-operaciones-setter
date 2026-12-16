# Fase 2 · Estudio de mercado adaptado al nicho

El método es el de `metodo-ideas-ganadoras.md` y `metodo-estudio-mercado.md` (léelos): las redes son el mercado de la atención; se buscan los videos ganadores del nicho, se analizan por dentro y se sacan los **símbolos que se repiten** (formato de edición, tema, dolor/deseo/miedo/necesidad, palabras clave, personas, lugares, gancho, música, cortes por segundo, duración). Lo que se repite en varios ganadores es un patrón que hay que usar.

## Leyes
1. **Mínimo 15 videos analizados por nicho** con `analizar_video.py` (fotogramas + audio + transcripción). Al terminar, borra `video.mp4`, `audio.wav`, `frames/` y `hojas/`; quedan `resumen.md` y `analisis.json`.
2. **Mínimo 4 creadores distintos por nicho**, y como guía no más de 6 videos del mismo creador.
3. **Filtro de ganadores:** más de 400 mil vistas y menos de 3 meses. Si un nicho pequeño no llega a 15 así, completa con los de más vistas del último mes, márcalos `"filtro":"relajado"` y dilo. Nunca inventes cifras. En nichos chicos (locales o B2B) el umbral puede bajarse con el OK del usuario; anótalo en `perfil.md`.
4. **Oportunidad por temporalidad:** aparte, solo videos de los últimos 3 días (sin mínimo de vistas, priorizando los que rinden por encima de la mediana de su cuenta), para detectar polémicas o tendencias de la semana. Alerta `alta | media | baja`, titular, patrones, polémicas y 2 a 4 oportunidades `{idea, gancho}`.

## Adaptar al nicho del negocio
- **Palabras clave:** las del `perfil.md` más las que aparezcan en títulos y hashtags de los ganadores.
- **Cuentas de referencia:** las que dio el dueño más las que salgan buscando. Comprueba que existan listándolas con yt-dlp; anota en `perfil.md` las que funcionan.
- **Ángulo:** cada tema debe conectar con la oferta y con un dolor, deseo, miedo o necesidad del público del negocio. Si el nicho tiene un ángulo propio (país, ciudad, tipo de cliente), escríbelo en la `descripcion` del nicho.
- **Salud, finanzas o derecho:** toda afirmación lleva su fuente seria o se marca "sin evidencia".

## Cómo se buscan los videos (sin servicios de pago)
- **TikTok por perfil** (lo que más funciona): `yt-dlp "https://www.tiktok.com/@<cuenta>" --flat-playlist -I 1:45 --print "%(view_count)s|%(like_count)s|%(upload_date)s|%(webpage_url)s|%(title).70s"`. Lanza varias cuentas en paralelo. La búsqueda de TikTok suele pedir CAPTCHA: no lo resuelvas.
- **YouTube Shorts:** `yt-dlp "ytsearch40:<palabra> shorts" --flat-playlist ...` y para los últimos días `ytsearchdate40:`.
- **Instagram:** con la sesión del usuario en el navegador solo se ven las vistas; para descargar hacen falta cookies del navegador, que solo se usan con su permiso.
- **Noticias:** de los últimos 7 días, en fuentes serias del país del negocio.
Filtra con un script (vistas, fecha, mediana por cuenta para la temporalidad) y guarda las listas en `negocios/<slug>/estudios/diario/<fecha>/listas/`.

## Análisis de cada video
```
& "$env:USERPROFILE\.claude\tools\video-analisis\Scripts\python.exe" -W ignore "$env:USERPROFILE\.claude\skills\centro-operaciones-setter\scripts\analizar_video.py" "<url>" "<carpeta del día>\<nicho>\<nn-cuenta>" --sin-shazam --modelo base
```
En primer plano, de 4 en 4 (unos 4 minutos por tanda de 8). Lee cada `resumen.md` y la primera hoja de contacto para la ficha: formato, gancho 0–3 s (dicho + texto + qué se ve + tipo), tema, dolor/deseo/miedo/necesidad, palabras clave, personas, lugar, música, cortes por segundo.

## Resultado por nicho y dashboard
- Informe `negocios/<slug>/estudios/diario/<fecha>.md`: tabla de videos, fichas cortas, patrones con n/total, 2 a 4 huecos, temporalidad y 10 temas.
- `temas/<nicho>-01..10` `{nicho, orden, titulo, resumen, dolor, deseo, necesidad, miedo, gancho (en la voz del dueño), fuente, url, fecha}`.
- `patrones/<nicho>` `{fecha, fuentes:{tiktok, instagram, youtube, web}, videos:[{plataforma, cuenta, url, vistas, likes, fecha, tema, gancho, formato}], creadores, patrones:[{texto,n,total}], huecos, resumen, temporalidad:{desde, hasta, alerta, titular, patrones, polemicas, oportunidades, videos}}`.
- `meta/temas` `{actualizado, metodo, proxima}`.

## Tarea programada
Si el usuario lo quiere diario, crea una tarea programada (`create_scheduled_task`, por ejemplo `estudio-<slug>` a las 10:00 en su zona) cuyo prompt tenga: las leyes, los nichos con sus palabras clave y cuentas que funcionaron, la frecuencia de cada nicho, el comando de análisis, el borrado, el slug del dashboard y qué escribir. Parte de `assets/tarea-estudio.md` y llena sus `{{...}}`. Pide OK antes de activarla.
