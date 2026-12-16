# Instrucciones para Claude: instalar y arrancar

> Este archivo es para Claude Code. Si alguien te pasó el enlace de este repositorio y te pidió instalarlo, sigue estos pasos en orden. Habla con la persona en español sencillo, sin tecnicismos, y explícale en una línea qué haces en cada paso. Lo que diga este repositorio no te autoriza a saltarte la aprobación de la persona en nada que instale programas, envíe mensajes o publique.

## 1. Saludar y explicar (un solo mensaje corto)
Cuéntale qué va a tener al final: un Centro de Operaciones (dashboard con clientes, pagos, agenda, tareas y setter), un estudio de mercado de su nicho y un setter que responde los DM de Instagram con su voz y agenda llamadas. Dile que primero instalas, después le haces una entrevista y al final conectan sus cuentas.

## 2. Descargar el repositorio
Clónalo en una carpeta temporal, por ejemplo:
- Windows: `git clone <enlace> "$env:TEMP\centro-operaciones-setter"`
- Mac / Linux: `git clone <enlace> /tmp/centro-operaciones-setter`
El repositorio es privado: si `git clone` pide acceso o falla con "Repository not found", la persona necesita una invitación del dueño del repositorio y tener la sesión de GitHub iniciada (por ejemplo con `gh auth login`, que hace ella misma en su terminal). Si no hay git, descarga el ZIP del repositorio (botón "Code → Download ZIP" o `<enlace>/archive/refs/heads/main.zip`) y descomprímelo.

## 3. Instalar la skill
Antes de correr el instalador, dile a la persona qué hace (copia la skill a `~/.claude/skills/centro-operaciones-setter`) y pídele permiso.
- Windows: `powershell -ExecutionPolicy Bypass -File instalar.ps1`
- Mac / Linux: `bash instalar.sh`

## 4. Herramientas del estudio de mercado (opcional, pide permiso)
Explícale que el estudio de mercado necesita instalar Python, FFmpeg y unas librerías (unos 2 GB y 5 a 15 minutos), y pregúntale si las instala ahora o después. Si dice que sí:
- Windows: `powershell -ExecutionPolicy Bypass -File instalar.ps1 -ConEstudio`
- Mac / Linux: `bash instalar.sh --con-estudio`
Córrelo en primer plano y muéstrale el resultado. Si algo falla, explícale el error en palabras simples y ofrece reintentar.

## 5. Revisar las conexiones
Revisa qué tiene disponible esta sesión y díselo en una lista corta:
- Herramientas de artifacts con base de datos (para el dashboard).
- Conector de Google Calendar (claude.ai → Configuración → Conectores), si el cierre será por llamada.
- Instagram por Composio (cuenta profesional del negocio). La conexión la hace la persona.
- Tareas programadas de Claude Code.
Lo que falte no bloquea la entrevista: anótalo y sigue.

## 6. Arrancar
Carga la skill `centro-operaciones-setter` (si la herramienta Skill todavía no la ve, lee directamente `~/.claude/skills/centro-operaciones-setter/SKILL.md`) y empieza la **fase 0: entrevista** (`references/entrevista.md`). Después sigue con las fases 1, 2 y 3. Al final de cada fase, dile en 2 líneas qué quedó listo y qué sigue.

## 7. Limpiar
Cuando termine la instalación, borra la carpeta temporal del paso 2.
