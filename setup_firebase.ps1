# Script de Configuración de Firebase para TechStore
# Ejecuta este script paso a paso para completar la configuración

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  Configuración de Firebase para TechStore" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# Paso 1: Verificar Flutter
Write-Host "[1/5] Verificando instalación de Flutter..." -ForegroundColor Yellow
flutter --version

# Paso 2: Instalar dependencias
Write-Host ""
Write-Host "[2/5] Instalando dependencias..." -ForegroundColor Yellow
flutter pub get

# Paso 3: Analizar código
Write-Host ""
Write-Host "[3/5] Analizando código..." -ForegroundColor Yellow
flutter analyze

# Paso 4: Configurar FlutterFire
Write-Host ""
Write-Host "[4/5] IMPORTANTE: Ahora debes configurar Firebase" -ForegroundColor Red
Write-Host "Ejecuta manualmente el siguiente comando:" -ForegroundColor Yellow
Write-Host "  C:\Users\CRECOS\AppData\Local\Pub\Cache\bin\flutterfire.bat configure" -ForegroundColor White
Write-Host ""
Write-Host "Este comando te permitirá:" -ForegroundColor Cyan
Write-Host "  - Seleccionar tu proyecto de Firebase" -ForegroundColor White
Write-Host "  - Generar automáticamente firebase_options.dart con tus credenciales" -ForegroundColor White
Write-Host "  - Configurar las plataformas (Android, iOS, Web)" -ForegroundColor White
Write-Host ""

$response = Read-Host "¿Deseas ejecutar flutterfire configure ahora? (s/n)"
if ($response -eq "s" -or $response -eq "S") {
    C:\Users\CRECOS\AppData\Local\Pub\Cache\bin\flutterfire.bat configure
}

# Paso 5: Verificar configuración
Write-Host ""
Write-Host "[5/5] Verificación final..." -ForegroundColor Yellow

if (Test-Path "lib\firebase_options.dart") {
    Write-Host "✓ firebase_options.dart encontrado" -ForegroundColor Green
} else {
    Write-Host "✗ firebase_options.dart NO encontrado" -ForegroundColor Red
}

if (Test-Path "lib\services\firebase_service.dart") {
    Write-Host "✓ firebase_service.dart encontrado" -ForegroundColor Green
} else {
    Write-Host "✗ firebase_service.dart NO encontrado" -ForegroundColor Red
}

if (Test-Path "lib\screens\firestore_example_screen.dart") {
    Write-Host "✓ firestore_example_screen.dart encontrado" -ForegroundColor Green
} else {
    Write-Host "✗ firestore_example_screen.dart NO encontrado" -ForegroundColor Red
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  Configuración Completada" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Próximos pasos:" -ForegroundColor Yellow
Write-Host "1. Ve a Firebase Console y habilita Firestore Database" -ForegroundColor White
Write-Host "2. Ejecuta: flutter run" -ForegroundColor White
Write-Host "3. Prueba la pantalla de ejemplo de Firestore" -ForegroundColor White
Write-Host ""
Write-Host "Lee FIREBASE_README.md para más detalles" -ForegroundColor Cyan
