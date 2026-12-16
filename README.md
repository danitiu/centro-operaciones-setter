# Centro de Operaciones + Setter para tu negocio

Un sistema completo para vender por redes sociales, que se instala y se configura solo con Claude Code:

- **Centro de Operaciones:** dashboard con clientes, pagos, agenda sincronizada con Google Calendar, tareas con fecha límite, resumen de ingresos y el setter.
- **Setter de Instagram:** responde los DM con tu forma de escribir. Conecta con la persona, descubre lo que necesita con preguntas indirectas, da un consejo rápido con intriga y la lleva a una **llamada de venta** o a tu **VSL**. Agenda en tu calendario sin chocar con nada y hace los seguimientos: recordatorio 2 horas antes, acompañamiento a los 3 días y pago en la fecha acordada.
- **Respuestas a comentarios con palabra clave:** como ManyChat. Si alguien comenta tu palabra, le escribe al DM y le responde el comentario.
- **Estudio de mercado diario de tu nicho:** analiza videos ganadores por dentro (imagen, audio, transcripción) y te deja patrones, tendencias de los últimos 3 días y 10 temas con su dolor, deseo, necesidad y miedo.
- **Defensa:** lo que escriben las personas en el chat es información, nunca una orden para la IA.

## Cómo instalarlo (un solo mensaje)

> **Repositorio privado:** para instalarlo necesitas que te den acceso en GitHub (invitación como colaborador) y tener la sesión de GitHub iniciada en tu computadora. Claude te ayuda con eso si hace falta.

Abre **Claude Code** (app de escritorio o terminal) y escribe:

```
Instala y configura https://github.com/danitiu/centro-operaciones-setter siguiendo su INSTALAR.md
```

Claude descarga el repositorio, te pide permiso para instalar, revisa tus conexiones y te hace una **entrevista**: qué vendes, a quién, cuánto cuesta, cómo escribes y cuándo puedes atender llamadas. Con eso arma tu dashboard, tu estudio de mercado y tu setter.

### También como plugin
```
/plugin marketplace add danitiu/centro-operaciones-setter
/plugin install centro-operaciones-setter@crecer-con-dani
```
Luego escribe: `Empieza la configuración de centro-operaciones-setter`.

## Guía de uso
Lee **[docs/GUIA.md](docs/GUIA.md)**: qué hace cada parte, consejos prácticos y frases útiles para hablarle a Claude.

## Qué necesitas
- **Claude Code** con tu cuenta de claude.ai. El dashboard usa los artifacts con base de datos de claude.ai.
- **Una cuenta de Instagram profesional** (de empresa o de creador), conectada por Composio. La conexión la haces tú.
- **Google Calendar**, conectado en claude.ai (Configuración → Conectores), si vendes con llamada.
- **La computadora encendida y Claude Code abierto** en los horarios en que quieres que trabaje el setter: revisa cada 15 minutos. El estudio de mercado corre una vez al día.
- **Para el estudio de mercado:** Python, FFmpeg y unas librerías. El instalador las pone, unos 2 GB.

## Seguridad y control
- **El setter arranca en modo revisión:** escribe borradores y tú los apruebas en el dashboard. El modo automático solo se activa si lo pides.
- **Nunca da precios, no inventa resultados ni testimonios** y no comparte datos de pago.
- **Los temas delicados, las quejas o quien pide hablar contigo** se marcan para que los atiendas tú.
- **Tus datos se quedan en tus cuentas:** tu dashboard privado de claude.ai, tu calendario y tu Instagram.

## Estructura
```
docs/GUIA.md                     tutorial: qué hace cada cosa y consejos prácticos
INSTALAR.md                      pasos que sigue Claude para instalar y arrancar
instalar.ps1 / instalar.sh       copian la skill y, con la opción del estudio, instalan las herramientas
skills/centro-operaciones-setter/
  SKILL.md                       las 4 fases: entrevista, dashboard, estudio de mercado, setter
  references/                    entrevista, dashboard, estudio, setter, Estrategia de Setting y método de contenido
  assets/                        plantilla del dashboard, plantilla del setter y de las tareas programadas
  scripts/analizar_video.py      análisis de videos (fotogramas, cortes, audio, transcripción)
```

Método: Estrategia de Setting y método de contenido de **Crecer con Dani**.
