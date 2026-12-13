# ============================================
#   frutidev - Lanzador Qwen 2.5 para Windows
# ============================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "        frutidev - Lanzador Qwen        " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# --- 1. Verificar si llama.cpp está instalado ---
$llamaPath = Get-Command "llama-cli" -ErrorAction SilentlyContinue
if (-not $llamaPath) {
    Write-Host "[frutidev] Instalando llama.cpp via winget..." -ForegroundColor Yellow
    winget install llama.cpp --accept-source-agreements --accept-package-agreements
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Error: No se pudo instalar llama.cpp. Instálalo manualmente desde https://github.com/ggerganov/llama.cpp/releases" -ForegroundColor Red
        exit 1
    }
    Write-Host "[frutidev] llama.cpp instalado. Reinicia la terminal si el comando no se reconoce." -ForegroundColor Green
}

# --- 2. Definir carpeta de modelos ---
$modelDir = "$env:USERPROFILE\models"
if (-not (Test-Path $modelDir)) {
    New-Item -ItemType Directory -Path $modelDir | Out-Null
}
$modelFile = "$modelDir\qwen2.5-1.5b-instruct-q4_k_m.gguf"

# --- 3. Descargar modelo si no existe ---
if (-not (Test-Path $modelFile)) {
    Write-Host "[frutidev] Descargando modelo Qwen 2.5 1.5B..." -ForegroundColor Yellow
    $url = "https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf"
    Invoke-WebRequest -Uri $url -OutFile $modelFile
    Write-Host "[frutidev] Modelo descargado." -ForegroundColor Green
} else {
    Write-Host "[frutidev] Modelo ya existe." -ForegroundColor Green
}

# --- 4. Ejecutar prueba ---
Write-Host ""
Write-Host "[frutidev] Ejecutando prueba..." -ForegroundColor Cyan
llama-cli -m $modelFile -p "Explica qué es Termux en una frase." -n 128

Write-Host ""
Write-Host "[frutidev] Sesión finalizada." -ForegroundColor Cyan
