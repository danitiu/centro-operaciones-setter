# Fase 1 · Centro de Operaciones

Es el dashboard del negocio: inicio con KPIs, horario (citas sincronizadas con Google Calendar), clientes con pagos y etapas, setter (leads, borradores para aprobar, comentarios con palabra clave), tareas con fecha límite, resumen mensual de ingresos y una sección por nicho con el estudio de mercado. 

## Crear el dashboard de un negocio nuevo
1. Copia `assets/centro-operaciones.html` a `negocios/<slug>/centro-operaciones/index.html`.
2. Llena el bloque `const NEGOCIO = {...}` al inicio del script con los datos de `perfil.md`:
   - `nombre` (título del dashboard), `dueno`, `llamada` (nombre de la llamada de venta), `servicio`.
   - `zona` (IANA, ej. `America/Mexico_City`), `locale` (ej. `es-MX`) y `moneda` (ej. `MXN`).
   - `nichos`: un objeto por nicho `{id, nombre, chip, color, descripcion}`. `id` corto sin tildes ni espacios (`cocina`, `fitness`); `chip` 2 a 4 letras; `color` uno de `cafe`, `morado`, `verde`, `ambar`, `rojo`; `descripcion` opcional (si el nicho tiene ángulo propio, como "qué significa para Colombia").
   Edítalo con un script o con Edit; no toques el resto de la página.
3. Antes de la primera publicación de la sesión, lee la guía del servidor de artifacts (`guide`, temas `pages`) y `describe_capabilities`: la página necesita **base de datos** (privada, lectura y escritura solo del dueño) y, para crear eventos desde la página, el conector de **Google Calendar** (`create_event`, `update_event`, `delete_event`).
4. Créalo con `publish_files` (título "Centro de Operaciones · <negocio>"). Queda privado. Guarda el enlace y el slug en `negocios/<slug>/README.md`.
5. Siembra la base de datos con `db_write`:
   - `config/setter` (ver `setter.md`), con `activo: false` y `modo: "revision"`.
   - `config/voz` `{ejemplos: "<mensajes reales del dueño, uno por línea>"}`.
   - `config/gcal` `{conectado: true}` solo si Google Calendar ya está conectado.
6. Dile al usuario qué tiene cada sección en 4 o 5 líneas y dale el enlace.

## Base de datos (colecciones)
- `clientes` `{nombre, instagram, email, telefono, servicio, pagos:[{monto, fecha}], pendiente, seguimiento (día acordado del siguiente pago o del seguimiento), segHecho, citaFecha, citaHora, etapa, notas, creado}`. Etapas: `agendado | porpagar | porempezar | enproceso | seguimiento | terminado | pausado` (vacío = automática).
- `citas` `{titulo, fecha, hora, duracion, invitado, notas, sync: "pendiente"|"google", gcalId, clienteId}`. Id `g_<eventId>` si viene de Google Calendar.
- `tareas` `{texto, fecha (fecha límite: "para máximo el…"), prioridad: alta|media|baja, hecha, hechaEn, creado}`. La página muestra cuántos días faltan o hace cuánto venció, desde cuándo está y deja cambiar la fecha límite. Al crear una tarea para el usuario, pregúntale para cuándo es si no lo dijo.
- `leads/<id de Instagram>`, `comentarios/<id del comentario>` y `videos/<mediaId>` (contexto de cada video con palabra clave: tema, promesa, público que llega, dolores, deseos, objeciones): los escribe el setter (`setter.md`).
- `temas/<nicho>-01..10`, `patrones/<nicho>`, `meta/temas`: los escribe el estudio de mercado (`estudio-mercado.md`).
- `config/setter`, `config/voz`, `config/gcal`.

Escribe siempre con `ifVersion` en documentos que ya existen (léelos antes) y una sola operación por documento en cada llamada.

## Cambios posteriores
Para agregar o quitar un nicho: edita `NEGOCIO.nichos` en la copia local y vuelve a publicar con `publish_files` sobre el mismo slug (o con `edit_version` si es un cambio pequeño). Antes de publicar desde la copia local, bájate la versión viva con `read_file` (`paths: ["index.html"]`) para no deshacer cambios hechos en otra sesión.
