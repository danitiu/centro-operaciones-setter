# Instalador de la skill "centro-operaciones-setter" (Windows)
# Uso:  powershell -ExecutionPolicy Bypass -File instalar.ps1            -> solo la skill
#       powershell -ExecutionPolicy Bypass -File instalar.ps1 -ConEstudio -> skill + herramientas del estudio de mercado
param([switch]$ConEstudio)
$ErrorActionPreference = 'Stop'
$raiz  = Split-Path -Parent $MyInvocation.MyCommand.Path
$skills = Join-Path $env:USERPROFILE '.claude\skills'
$dest  = Join-Path $skills 'centro-operaciones-setter'

New-Item -ItemType Directory -Force $skills | Out-Null
if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
Copy-Item -Recurse (Join-Path $raiz 'skills\centro-operaciones-setter') $dest
Write-Host "OK  Skill instalada en $dest"

if (-not $ConEstudio) { Write-Host 'Listo. (Para el estudio de mercado vuelve a correrlo con -ConEstudio)'; exit 0 }

function Actualizar-Path { $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User') }
function Instalar-Winget($id) { winget install --id $id -e --silent --accept-source-agreements --accept-package-agreements | Out-Host; Actualizar-Path }

if (-not (Get-Command python -ErrorAction SilentlyContinue) -or ((python --version 2>&1) -notmatch 'Python 3\.(1[0-9])')) {
  Write-Host '...  Instalando Python 3.12'; Instalar-Winget 'Python.Python.3.12'
}
if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) { Write-Host '...  Instalando FFmpeg'; Instalar-Winget 'Gyan.FFmpeg' }

$tools = Join-Path $env:USERPROFILE '.claude\tools\video-analisis'
if (-not (Test-Path (Join-Path $tools 'Scripts\python.exe'))) {
  Write-Host '...  Creando entorno de Python para el análisis de videos'
  python -m venv $tools
}
$py = Join-Path $tools 'Scripts\python.exe'
& $py -m pip install --upgrade pip | Out-Host
& $py -m pip install -r (Join-Path $raiz 'requirements.txt') | Out-Host
& $py -c "import faster_whisper, scenedetect, cv2, librosa; print('OK  Herramientas del estudio de mercado listas')"
