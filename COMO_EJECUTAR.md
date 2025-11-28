# 🚀 INSTRUCCIONES PARA EJECUTAR LA APP

## ✅ Estado: PROYECTO LISTO PARA EJECUTAR

---

## 📱 OPCIÓN 1: Ejecutar en Emulador Android (RECOMENDADO)

### Paso 1: Iniciar el emulador
```bash
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"
flutter emulators --launch Medium_Phone_API_36.1
```

**Espera unos segundos** hasta que el emulador Android se abra completamente.

### Paso 2: Ejecutar la aplicación
En una **nueva terminal** (deja la anterior abierta):
```bash
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"
flutter run
```

**¡Listo!** La app se instalará y ejecutará en el emulador. 🎉

---

## 🌐 OPCIÓN 2: Ejecutar en Chrome (Más rápido)

```bash
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"
flutter run -d chrome
```

La aplicación se abrirá automáticamente en Google Chrome.

---

## 💻 OPCIÓN 3: Ejecutar en Windows

```bash
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"
flutter run -d windows
```

Se abrirá como una aplicación de escritorio nativa de Windows.

---

## 🎯 OPCIÓN 4: Desde VS Code (MÁS FÁCIL)

### Método A: Con emulador
1. Abre VS Code
2. Abre la carpeta: `c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres`
3. Abre el archivo `lib/main.dart`
4. En la esquina inferior derecha, haz clic en donde dice el dispositivo
5. Selecciona "Medium Phone API 36.1" (el emulador se iniciará automáticamente)
6. Presiona **F5** o haz clic en el botón ▶️ "Run and Debug"

### Método B: Con Chrome (más rápido para pruebas)
1. Abre VS Code
2. Abre la carpeta: `c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres`
3. Abre el archivo `lib/main.dart`
4. En la esquina inferior derecha, selecciona "Chrome"
5. Presiona **F5**

---

## ⚡ COMANDO RÁPIDO (RECOMENDADO PARA PRINCIPIANTES)

### Para Chrome (sin emulador):
```powershell
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"; flutter run -d chrome
```

Copia y pega este comando completo en PowerShell y presiona Enter.

---

## 🔍 Verificar que todo está bien

Antes de ejecutar, puedes verificar:

```bash
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"
flutter analyze
```

**Resultado esperado:** `No issues found!` ✅

---

## 📋 Dispositivos Disponibles Actualmente

Ejecuta este comando para ver qué dispositivos tienes:
```bash
flutter devices
```

**Dispositivos detectados en tu sistema:**
- ✅ Chrome (web) - Listo para usar
- ✅ Edge (web) - Listo para usar  
- ✅ Windows (desktop) - Listo para usar
- ✅ Medium Phone API 36.1 (emulador Android) - Disponible

---

## 🎮 Controles Durante la Ejecución

Cuando la app esté corriendo, puedes usar estos atajos:

- **r** - Hot reload (recarga rápida sin reiniciar)
- **R** - Hot restart (reinicio completo)
- **h** - Ayuda (ver todos los comandos)
- **q** - Salir de la aplicación

---

## 🐛 Solución de Problemas

### Si el emulador no inicia:
```bash
flutter emulators --launch Medium_Phone_API_36.1
```
Espera 30-60 segundos hasta que aparezca la pantalla del Android.

### Si dice "No devices found":
1. Verifica que el emulador esté completamente iniciado
2. Ejecuta: `flutter devices` para verificar
3. Espera unos segundos más

### Si hay error de compilación:
```bash
flutter clean
flutter pub get
flutter run
```

---

## 📸 Lo que Verás al Ejecutar

1. **Pantalla de Login** (primera pantalla)
   - Campos: Nombre, Correo, Contraseña
   - Botón "Enviar"
   - Link "Regístrate"

2. **Al hacer clic en "Regístrate"**: Formulario completo con 7 campos

3. **Al hacer login/registro**: Pantalla principal con:
   - TabBar con 5 categorías
   - Lista de productos
   - Menú lateral

---

## ✅ Lista de Verificación Antes de Ejecutar

- [x] Flutter instalado (versión 3.35.7) ✅
- [x] Dependencias descargadas (`flutter pub get`) ✅
- [x] Sin errores de compilación (`flutter analyze`) ✅
- [x] Emulador disponible (Medium Phone API 36.1) ✅
- [x] Chrome/Edge disponibles para web ✅

---

## 🎯 COMANDO ÚNICO PARA EJECUTAR TODO

### Opción A: En Chrome (MÁS RÁPIDO - RECOMENDADO PARA PRUEBA RÁPIDA)
```powershell
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"; flutter run -d chrome
```

### Opción B: En Emulador Android (MÁS REALISTA)
```powershell
# Terminal 1 - Iniciar emulador
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"; flutter emulators --launch Medium_Phone_API_36.1

# Esperar 30 segundos, luego en Terminal 2:
cd "c:\Users\CRECOS\Desktop\dark\tareaLunes3\tarealunestres"; flutter run
```

---

## 🎉 ¡Eso es todo!

La aplicación está **100% lista** para ejecutarse. Solo elige una de las opciones anteriores y disfruta de tu app de TechStore.

**Tiempo estimado de primera ejecución:**
- Chrome: 30-60 segundos
- Emulador Android: 2-3 minutos (incluye iniciar emulador)
- Windows: 1-2 minutos

---

## 📞 Ayuda Rápida

Si algo no funciona, verifica:
1. ¿Estás en la carpeta correcta? → Debe ser `tarealunestres`
2. ¿Ejecutaste `flutter pub get`? → Hazlo primero
3. ¿El emulador está corriendo? → Debe estar completamente iniciado
4. ¿Chrome está instalado? → Para opción web

---

**¡Tu app TechStore está lista para impresionar! 🚀📱**
