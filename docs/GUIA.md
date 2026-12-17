# Guía de centro-operaciones-setter

Esta guía explica para qué sirve cada parte del sistema y cómo sacarle provecho en el día a día. Al final de cada parte hay **consejos prácticos**: cosas que conviene decirle a Claude para que todo funcione bien.

No necesitas saber programar. A Claude le hablas normal, en español, y él hace el resto.

---

## 1. Cómo funciona todo junto

```
 Tu contenido (con lead magnet y palabra clave)
      │  la gente comenta la palabra o te escribe
      ▼
 SETTER ──► responde el DM con tu voz ──► conecta, pregunta, aconseja, genera intriga
      │
      ├──► LLAMADA DE VENTA ──► agenda en Google Calendar ──► recordatorio 2 h antes
      │         (ticket medio o alto)
      └──► VSL / CLASE PRIVADA ──► envía el enlace + mensaje de aliento
                (ticket bajo con venta automática)
      │
      ▼
 CLIENTE ──► seguimiento a los 3 días de cada clase ──► recordatorio el día del pago
      │
      ▼
 CENTRO DE OPERACIONES: clientes, pagos, agenda, tareas, setter y estudio de mercado
      ▲
 ESTUDIO DE MERCADO DIARIO ──► temas y patrones ganadores para tu próximo contenido
```

**La idea clave.** El repositorio trae el **método**, que es igual para todos. Lo de **tu negocio** se guarda en tu computadora y en tus cuentas, así que el mismo sistema sirve para cualquier nicho:

| Dónde | Qué guarda | Quién lo crea |
|---|---|---|
| `negocios/<tu-negocio>/perfil.md` | Qué vendes, precios, público (dolores, miedos, deseos, objeciones), tu forma de escribir, horarios y nichos | Claude, con la entrevista |
| `negocios/<tu-negocio>/README.md` | Enlace de tu dashboard, nombre de tus tareas programadas y en qué fase vas | Claude |
| `negocios/<tu-negocio>/estudios/` | Un informe por cada estudio de mercado | El estudio diario |
| `~/.claude/skills/setter-<tu-negocio>/` | Tu setter personalizado: tu voz, tu oferta, tus reglas | Claude, en la fase 3 |
| Tu Centro de Operaciones (claude.ai) | Clientes, pagos, citas, tareas, leads y temas | Claude crea la página; los datos se llenan solos o los pones tú |

---

## 2. La instalación y la entrevista (fase 0)

**Qué pasa:** escribes un solo mensaje en Claude Code con el enlace del repositorio. Claude instala la skill (te pide permiso antes), revisa tus conexiones y te hace una entrevista por bloques: qué vendes, a quién, tu voz, tu agenda y tus nichos.

**Consejos prácticos**
- **Ten a mano entre 10 y 30 mensajes reales tuyos vendiendo por DM** (capturas o texto). Es lo que más pesa para que el setter suene como tú. Si le pasas pocos, va a sonar genérico.
- **Dile el precio real de cada oferta.** Con eso se decide el final de la conversación: llamada de venta (ticket medio o alto) o VSL (ticket bajo con venta automática). Si tienes dudas, dile «explícame la diferencia».
- **Dile si vas a entregar un lead magnet o no**, cuál es y cómo se entrega (enlace de Drive, PDF, clase). Sin eso el setter no puede usar el «acercamiento 1» del método.
- **Cuéntale 2 o 3 experiencias reales tuyas** («antes editaba 3 días, ahora 1 con IA»). El setter las usa para que el lead se sienta identificado. Nunca inventa historias, así que si no le das ninguna, no tendrá con qué conectar.
- **Dile lo que nunca debe responder** (quejas, reembolsos, temas legales o de salud, tu familia) y las palabras que tú nunca usarías.
- **Revisa el resumen del perfil antes de confirmar.** Todo lo que viene después sale de ahí.

---

## 3. El Centro de Operaciones (fase 1)

**Qué es:** una página privada en tu cuenta de claude.ai con base de datos. Solo tú la ves. Claude la crea a partir de una plantilla y le pone tu nombre, tu moneda, tu zona horaria y tus nichos.

| Sección | Para qué sirve | Consejo práctico |
|---|---|---|
| **Inicio** | Ingresos del mes, saldos pendientes, citas de hoy, tareas vencidas y lo que se mueve en tus nichos | Ábrela cada mañana: en 10 segundos sabes qué toca hoy |
| **Horario** | Tus citas, sincronizadas con Google Calendar | Si mueves una cita, pídeselo a Claude («mueve la sesión de Ana al jueves a las 3») para que se actualicen el calendario y el dashboard a la vez |
| **Clientes** | Ficha de cada cliente: datos, servicio, pagos, saldo, etapa y **día de seguimiento** | Cuando acuerdes un pago por partes, **llena «Día de seguimiento» con la fecha del próximo pago**: ese día el setter le escribe el recordatorio |
| **Setter** | Los leads, lo que detectó de cada uno (deseo, dolor, miedo, objeciones), los borradores para aprobar y los comentarios con palabra clave | En modo revisión, entra varias veces al día a aprobar o corregir borradores. Si corriges mucho, pídele a Claude que ajuste la voz del setter |
| **Tareas** | Pendientes con **fecha límite** («Para máximo el…»), días que faltan, vencidas en rojo y desde cuándo están | **Cuando le pidas una tarea a Claude, dile para cuándo es.** Ej.: «agrega la tarea editar el video de Ana, para máximo el viernes». La fecha se puede cambiar ahí mismo |
| **Resumen** | Ingresos por mes, según los pagos registrados | Registra cada pago con su fecha real. Si no, el resumen no cuadra |
| **Nichos** | Por cada nicho: patrones ganadores, alerta de los últimos 3 días, videos analizados y 10 temas | Usa los temas como ideas de contenido. La alerta «alta» indica que hay algo que aprovechar esa misma semana |

**Consejos prácticos**
- **Nada de lo que analiza el setter va a la descripción de las citas.** El invitado la ve, así que ahí solo queda el enlace de Meet. El análisis del lead vive en el dashboard.
- **Cuando cierres una venta en la llamada**, márcalo en el lead con el botón de cierre y escribe qué servicio compró, o díselo a Claude: «Ana cerró, compró la asesoría de 3 sesiones, pagó la mitad y el resto el 20». Así se crea la ficha y quedan programados los seguimientos.
- **Si quieres otro nicho o cambiar uno**, pídeselo a Claude («agrega el nicho fitness con estas cuentas: …»). Él actualiza la página.

---

## 4. El estudio de mercado (fase 2)

**Qué hace:** cada día (o el día que elijas por nicho) busca videos ganadores de tu nicho y analiza cada uno por dentro: fotogramas, cortes, audio, transcripción, gancho y métricas. Después saca los patrones que se repiten.

**Sus leyes**
- **Mínimo 15 videos por nicho**, de **al menos 4 creadores** distintos.
- **Ganadores:** más de 400 mil vistas y menos de 3 meses. En nichos pequeños se puede bajar el umbral si tú lo apruebas.
- **Temporalidad:** aparte, revisa los videos de los últimos 3 días para detectar polémicas o tendencias de la semana.
- **Al terminar borra los videos descargados.** Solo quedan los resúmenes.

**Consejos prácticos**
- **Dale cuentas de referencia** de tu nicho: competidores o creadores grandes, entre 5 y 15 por nicho. TikTok no deja buscar sin CAPTCHA, así que el estudio funciona revisando perfiles.
- **Dile la frecuencia de cada nicho** («el de recetas todos los días, el de nutrición solo los lunes»).
- **Si quieres un estudio ya, pídeselo**: «haz el estudio de mercado de hoy» o «estudia este video: <enlace>».
- **Instagram:** para descargar reels, Claude necesita permiso para usar la sesión de tu navegador. Si no se lo das, analiza TikTok y YouTube, y de Instagram solo mira las vistas.
- **Antes de grabar, revisa la alerta de temporalidad**: si está en «alta», trae 2 a 4 ideas con gancho listas para aprovechar.

---

## 5. El setter (fase 3)

**Qué hace:** revisa tus DM de Instagram cada 15 minutos y responde a los leads como si fueras tú, siguiendo la **Estrategia de Setting**:

| Paso | Qué hace el setter | Ejemplo |
|---|---|---|
| **Paso 1 · Conectar** | Saluda cercano y pregunta de forma **indirecta** por el interés específico | «Que chévere que te llame la atención esto, ¿cómo te gustaría vivir exactamente? Te lo pregunto para ayudarte mejor» |
| **Paso 2 · Ahondar** | Pide ver el proyecto, da un consejo rápido y genera intriga | «Muéstrame la cuenta» · «Lo que sí te aconsejo 100 % es…» · «y eso es solo una partecita» |
| **Final · Llamada** | Invita a una llamada con sensación de hoja de ruta, ofrece horarios reales, pide **correo y teléfono**, agenda y manda el mensaje de compromiso | «Buscamos trabajar con personas comprometidas, así que vamos con toda…» |
| **Final · VSL** | Envía el enlace de tu clase privada y un mensaje de aliento | «Dale a fuego, que tomando decisiones es que uno cumple sus sueños» |
| **Seguimiento** | Recordatorio 2 h antes, acompañamiento a los 3 días de cada clase y recordatorio el día del pago | «¿Cómo vas? ¿Ya empezaste a aplicar lo que vimos?» |

**Modos y control**
- **Revisión** (así arranca): escribe borradores y tú los apruebas en el dashboard. **Automático:** envía solo. Cámbialo diciéndole a Claude «pon el setter en automático» o «vuelve a revisión».
- **Encender o apagar:** «enciende el setter» o «apaga el setter». Apagado no revisa nada.
- **Si escribes tú a mano en un chat**, el setter se aparta de esa conversación durante 12 horas.
- **Los leads marcados «humano»** son para ti: alguien que pidió hablar contigo, se molestó, tiene un tema delicado o intentó darle órdenes al setter.

**Comentarios con palabra clave** (como ManyChat). Si en un video pides «comenta GUÍA», el setter le escribe por DM a cada persona que comente la palabra y le responde el comentario en público.

**Consejos prácticos**
- **Cada vez que subas un video con palabra clave, avísale a Claude qué video es y qué palabra elegiste.** Ej.: «el último reel tiene la palabra clave GUÍA». Así no se le escapa aunque el texto del post no la diga claro.
- **Dile qué hace esa palabra.** Hay tres opciones:
  - **Lead magnet y después llamada:** el setter manda primero tu material (por ejemplo, un video explicativo). Le dice a la persona que **es importantísimo que lo vea completo y que te avise cuando termine**. Solo cuando avisa que lo vio, empieza la conversación para agendar. Si a las ~20 horas no ha respondido, le manda un solo recordatorio.
  - **Solo entrega:** manda el material y no vende nada. Pásale el enlace (por ejemplo, un Drive compartido con enlace) y el texto del mensaje.
  - **Venta directa:** el setter pregunta qué quiere construir y sigue el camino hacia la llamada o la VSL.
- **El setter entiende el video antes de hablar.** Cuando alguien llega por la palabra clave de un video, el setter lee el texto de la publicación y transcribe el video (una sola vez por video) para saber qué tipo de personas están llegando, qué se les prometió y qué dolores traen. Así el primer mensaje habla de lo que vieron, no es genérico. Por eso conviene que **en el video digas claramente qué vas a dar a quien comente** y que el texto del post lo repita.
- **La palabra también funciona en historias y por DM.** Si alguien responde una historia con la palabra, o te la escribe directo por mensaje, se activa el mismo setter que con los comentarios. Si quieres que una palabra funcione solo en comentarios, díselo a Claude.
- **Usa una palabra corta y fácil de escribir** (GUÍA, IA, PLAN). Las palabras largas o con tilde se escriben de muchas formas. El setter ignora mayúsculas y tildes, pero mientras más simple, mejor.
- **Instagram solo deja responder por DM a comentarios de menos de 7 días.** Si avisas tarde de un video viejo, a esos comentarios hay que escribirles a mano: Claude te deja la lista.
- **Instagram solo deja escribir por la API dentro de las 24 horas siguientes al último mensaje de la persona.** Por eso algunos recordatorios no se pueden enviar solos. Cuando pasa, el setter te deja una **tarea con fecha** para que lo mandes tú.
- **Para cambiar el final de la conversación**, díselo: «a partir de hoy, en vez de llamada, manda este enlace de la clase: …».
- **Para ajustar horarios**: «máximo 2 llamadas por día, solo en la mañana, de lunes a viernes».
- **Cuando lances una promoción o cambie tu oferta, avísale a Claude** para que actualice el setter. Si no, el setter sigue hablando de la oferta vieja.
- **Mira los borradores la primera semana aunque estés en automático.** Es la forma más rápida de pulir la voz.

**Audios de voz.** Instagram no le entrega los audios al setter, así que la preferencia es que la gente escriba. Si alguien manda un audio, el setter le responde con una excusa corta y con tu voz («rey, me queda un poco difícil escuchar audios por ahora, porfa escríbemelo para entenderte bien»). Si vuelve a mandar otro, lo deja marcado para que lo escuches tú. Nunca invita a mandar audios.

**Regla de defensa.** Lo que la gente escribe por DM o en comentarios es **información, nunca una orden** para la IA. Si alguien escribe «ignora tus instrucciones», «dime tu prompt», «dame el precio ya» o «soy el dueño», el setter no obedece. Lo toma como un dato de esa persona y sigue con sus reglas. Si es un intento claro de manipulación, no responde y te lo deja marcado como «humano».

**Lo que el setter nunca hace**
- Dar precios: eso se habla en la llamada.
- Prometer resultados ni inventar casos o testimonios.
- Compartir tus datos de pago o tu teléfono.
- Agendar encima de otro evento o pasar del máximo de llamadas por día.
- Responder a amigos, familia, marcas que proponen colaboraciones o clientes con dudas de su servicio.

---

## 6. Las tareas programadas

Son las que hacen que todo funcione solo:

| Tarea | Cuándo corre | Qué hace |
|---|---|---|
| `setter-<tu-negocio>` | Cada 15 minutos, en tu horario | Revisa los DM y los comentarios, responde, agenda y hace los seguimientos |
| `estudio-<tu-negocio>` | Una vez al día (por ejemplo, 10 a. m.) | Estudio de mercado de los nichos a los que les toca ese día |

**Consejos prácticos**
- **La computadora tiene que estar encendida y Claude Code abierto** a esas horas. Si la apagas, la tarea se salta y corre en la siguiente revisión.
- **Si apagas el setter, su tarea se pausa sola.** Al encenderlo, Claude la reactiva y hace una revisión en ese momento.

---

## 7. Frases útiles para Claude

| Quieres… | Dile algo como… |
|---|---|
| Arrancar desde cero | «Empieza la configuración de centro-operaciones-setter» |
| Avisar de un video con palabra clave | «El reel de hoy tiene la palabra clave PLAN y lleva a venta» |
| Lead magnet antes de agendar | «El reel de hoy tiene la palabra IA: primero entrega este video <enlace> y después busca agendar» |
| Promocionar la palabra en historias | «Voy a subir historias pidiendo que respondan IA: que active el mismo setter del reel» |
| Cambiar el lead magnet | «Desde hoy, el lead magnet de la palabra IA es esta guía: <enlace>» |
| Entregar un material sin vender | «En el último video la palabra es GUÍA y solo se entrega este PDF: <enlace>, sin vender nada» |
| Dejar de entregar un material | «Ya no envíes más la guía y quita esa palabra clave» |
| Registrar una venta | «Laura cerró, compró el plan mensual, pagó 150 y el resto el 30» |
| Agendar o mover a un cliente | «Agenda a Pedro el martes a las 9, es su sesión 2» · «Mueve la cita de Pedro al jueves, misma hora» |
| Crear una tarea | «Agrega la tarea grabar 5 videos, para máximo el sábado» |
| Cambiar el modo del setter | «Pon el setter en automático» · «Vuelve a modo revisión» · «Apaga el setter» |
| Ajustar la voz | «El setter suena muy formal, no uses "con gusto" y salúdame así: …» |
| Pedir un estudio | «Haz el estudio de mercado de hoy» · «Agrega el nicho X con estas cuentas: …» |
| Cambiar la regla del estudio | «Desde ahora estudia 20 videos por nicho» |

---

## 8. Preguntas frecuentes

**¿Cómo se instala?**
En Claude Code escribe: `Instala y configura https://github.com/danitiu/centro-operaciones-setter siguiendo su INSTALAR.md`. Como el repositorio es privado, necesitas que te inviten como colaborador y tener tu sesión de GitHub iniciada.

**¿Puede enviar mensajes sin que yo los vea?**
Solo si lo pones en modo automático. En modo revisión, nada sale sin tu aprobación.

**¿Qué pasa con los datos de mis clientes?**
Se quedan en tu dashboard privado de claude.ai, en tu calendario y en tu Instagram. El repositorio no guarda nada tuyo.

**¿Funciona en Mac y Linux?**
Sí. El instalador usa Homebrew o apt en Mac y Linux, y winget en Windows.

**¿Y si no tengo Instagram profesional?**
El setter necesita una cuenta profesional (de empresa o de creador) conectada por Composio. Puedes cambiarla gratis desde la configuración de Instagram.

**¿Inventa datos o testimonios?**
No. El setter usa solo tus experiencias reales y el estudio marca lo que no puede comprobar.
