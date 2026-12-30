# Script para iniciar servidor de prueba del cotizador responsive
# Coraline Acuarios - TEST-MOBILE

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  COTIZADOR 3D - SERVIDOR DE PRUEBA" -ForegroundColor Cyan
Write-Host "  Optimización Responsive Mobile" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$testPath = "c:\Users\Sergio\OneDrive\Presupuestos local\AQUI BELEN\acuarios-web\TEST-MOBILE"

# Verificar que existe la carpeta
if (-not (Test-Path $testPath)) {
    Write-Host "❌ ERROR: No se encontró la carpeta TEST-MOBILE" -ForegroundColor Red
    Write-Host "   Ruta esperada: $testPath`n" -ForegroundColor Yellow
    pause
    exit
}

Write-Host "📁 Carpeta encontrada: $testPath" -ForegroundColor Green
Write-Host "`n🚀 Iniciando servidor local en puerto 8080...`n" -ForegroundColor Yellow

cd $testPath

# Verificar si Python está disponible
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✅ Python encontrado: $pythonVersion" -ForegroundColor Green
    Write-Host "`n📡 Servidor HTTP iniciado en:" -ForegroundColor Cyan
    Write-Host "   http://localhost:8080/cotizador-3d.html`n" -ForegroundColor White -BackgroundColor Blue
    Write-Host "🔍 Para probar en móvil:" -ForegroundColor Yellow
    Write-Host "   1. Abre el navegador en la URL de arriba" -ForegroundColor White
    Write-Host "   2. Presiona F12 para abrir DevTools" -ForegroundColor White
    Write-Host "   3. Presiona Ctrl+Shift+M para modo dispositivo" -ForegroundColor White
    Write-Host "   4. Selecciona iPhone, Samsung Galaxy, etc.`n" -ForegroundColor White
    Write-Host "⚠️  Para detener el servidor: Presiona Ctrl+C`n" -ForegroundColor Red
    
    # Iniciar servidor
    python -m http.server 8080
}
catch {
    Write-Host "❌ ERROR: Python no está instalado o no está en PATH" -ForegroundColor Red
    Write-Host "`n📝 Alternativas:" -ForegroundColor Yellow
    Write-Host "   1. Instalar Python desde https://www.python.org/" -ForegroundColor White
    Write-Host "   2. Usar Live Server de VS Code (extensión)" -ForegroundColor White
    Write-Host "   3. Abrir directamente: file:///$testPath/cotizador-3d.html`n" -ForegroundColor White
    pause
}
