# Fase 3 · Setter del negocio

El setter conversa por DM de Instagram con la voz del dueño y sigue la **Estrategia de Setting** (`estrategia-setting.md`, documento original). Se monta como una skill propia del negocio más una tarea programada que corre cada 15 minutos.

## Resumen del método (detalle en `estrategia-setting.md`)
- **Acercamiento 1 · lead magnet:** el contenido da algo de valor gratis (entretiene, motiva o enseña), rompe objeciones, activa el sesgo de retribución y consigue datos. Termina con intriga y la oferta de ayudar más, para que la gente escriba. Ayuda a diseñarlo con `metodo-cta.md`.
- **Paso 1 · cuando escriben:** conectar emocionalmente (cordial pero cercano) e identificar el interés específico con **preguntas indirectas**: dónde está, a dónde quiere llegar, dolores, miedos, necesidades y deseos, sin preguntarlos directo ni etiquetarlos.
- **Paso 2:** ahondar (que muestre su proyecto, "para ayudarte mejor"), dar un consejo rápido y simple, generar intriga ("es solo una pequeña parte") y conectar con el final.
- **Final según el ticket:**
  - **VSL** (ticket bajo con venta automatizada): enviar el link de la "clase privada" donde se explica cómo solucionar su problema, y un mensaje de aliento ("dale a fuego que tomando decisiones es que uno cumple sus sueños").
  - **Llamada de venta** (ticket medio y alto, ofertas combinadas): invitar a una llamada con sensación de hoja de ruta, paso a paso; al aceptar, pedir **correo y teléfono** y guardarlos (base para controlar dinero, servicios y etapa); mensaje final de compromiso ("buscamos trabajar con personas comprometidas, así que vamos con toda, recuerda estar a tiempo, en un espacio tranquilo y con toda la actitud").
- **Contexto del video:** cuando alguien llega por la palabra clave de un video, el setter primero entiende ese video (texto + transcripción, una vez por video, en `videos/<mediaId>`) para saber qué tipo de personas están llegando, qué se les prometió y qué dolores traen, y lo usa en la conversación (sección 7d de la plantilla).
- **Seguimiento:** de asistencia (2 horas antes), de acompañamiento (3 días después de la clase) y de pago (el día acordado para el siguiente pago).

## Montarlo
1. **Conexiones** (las autoriza el dueño): Instagram del negocio por Composio (toolkit `instagram`; si la cuenta no es la del usuario de esta sesión, debe ser una conexión aparte) y Google Calendar si el cierre es por llamada.
2. **Skill del negocio:** copia `assets/setter-plantilla.md` a `~/.claude/skills/setter-<slug>/SKILL.md` y reemplaza todos los `{{...}}` con `perfil.md`:
   - `{{bloque_cierre}}`: para llamada, los 4 pasos (invitación con la frase de hoja de ruta → 1 o 2 horarios reales → correo y teléfono → agendar + mensaje de compromiso); para VSL, link + aliento y etapa `vsl`. Usa las frases del documento adaptadas a la voz del dueño (vocativos, dialecto).
   - `{{voz}}`: saludos, vocativos, afirmaciones, muletillas, emojis y 1 o 2 conversaciones reales completas del dueño como modelo.
   - Mensajes de seguimiento en la voz del dueño, basados en los ejemplos del documento.
   - Busca que no quede ningún `{{` (`grep "{{"`). Lo que no sepas, pregúntalo; no lo inventes.
3. **Configuración** en `config/setter`: `{activo: false, modo: "revision", cierre: "llamada"|"vsl", vslUrl, duracion, franjas: ["09:00", ...], dias: [1..6], maxPorDia, desde: <ahora>, comentariosActivo: true, mensajeComentario, respuestasComentario: [10 variaciones en la voz del dueño], palabrasClave: [{palabra, mediaId?, tipo?, mensaje?}]}`.
   - Cada vez que el dueño avise de un video con palabra clave, agrega la entrada con el `mediaId` de ese video (búscalo con INSTAGRAM_GET_IG_USER_MEDIA y confírmale cuál es).
   - Pregúntale siempre si esa palabra **lleva a venta** (entrada normal: el setter sigue el camino hacia la llamada o la VSL) o **empieza entregando un lead magnet y después agenda** (`tipo: "leadmagnet"`, con `leadMagnet: {url, descripcion}` y `mensaje`: enlace + "es importantísimo que lo veas completo" + "avísame cuando termines de verlo"; la secuencia de agendamiento arranca solo cuando el lead dice que ya lo vio, sección 7e de la plantilla; el lead magnet lo decide el dueño y puede cambiar por video), o **solo entrega un material sin vender** (`tipo: "entrega"`, `mensaje` con el texto y los enlaces del material; esos leads quedan en etapa `entrega` y no se les vende nada). Si el material está en Drive, compártelo «cualquiera con el enlace» solo con su OK.
   - La palabra también se activa si la responden en una **historia** o la escriben por **DM** (sección 7f de la plantilla): mismo mensaje, mismo lead magnet y misma secuencia. Para limitarla, usa `canales: ["comentarios","historias","dm"]` en la entrada.
   - Cuando el dueño diga que ya no se entregue, quita la entrada de `palabrasClave`.
4. **Tarea programada** `setter-<slug>` (cron `*/15 7-21 * * *` en la zona del negocio), **creada desactivada**. Parte de `assets/tarea-setter.md` y llena sus `{{...}}`: carga la skill `setter-<slug>` y sigue sus pasos (1 leer config y pausarse si `activo` es false; 2 leer voz y leads; 3 enviar lo aprobado y agendar; 4 nuevos mensajes; 4b confirmaciones; 4c comentarios con palabra clave; 5 seguimientos; 6 `ultimaRevision`). 
5. **Prueba en seco:** corre un ciclo en modo revisión con el setter activo y muéstrale al dueño 2 o 3 borradores. Ajusta la voz con lo que corrija.
6. **Encender / apagar:** "enciende el setter" = `config/setter.activo: true` + tarea `enabled: true` + correr un ciclo ya. "Apágalo" = `activo: false` + `enabled: false`. Modo `auto` solo cuando el dueño lo pida.

## Límites de Instagram que hay que explicar
- Los audios de voz no llegan por la API (aparecen como mensaje vacío "no compatible"). El setter pide con una excusa corta que lo escriban (sección 7g de la plantilla) y, si insisten con audios, se los deja marcados al dueño.
- La API solo deja escribir dentro de las 24 horas siguientes al último mensaje de la persona. Por eso los recordatorios y seguimientos a gente que no ha escrito hace días pueden fallar: el setter los deja como **tarea con fecha límite** en el dashboard para que el dueño los mande a mano.
- La respuesta privada a un comentario solo funciona si el comentario tiene menos de 7 días.
