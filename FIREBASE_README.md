# Configuración de Firebase para TechStore

## ✅ Pasos Completados

1. ✅ Dependencias agregadas a `pubspec.yaml`:
   - `firebase_core: ^2.0.0`
   - `cloud_firestore: ^4.0.0`

2. ✅ Instalación de herramientas:
   - Flutter pub get ejecutado
   - Firebase CLI instalado
   - FlutterFire CLI instalado

3. ✅ Archivos creados:
   - `lib/firebase_options.dart` (plantilla)
   - `lib/main.dart` (actualizado con inicialización de Firebase)
   - `lib/services/firebase_service.dart` (servicios de Firestore)

## 🔧 Pasos Pendientes (Requieren Configuración Manual)

### Paso 1: Configurar Firebase Console

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Selecciona tu proyecto existente "VENTASia" o crea uno nuevo
3. Añade una aplicación Android/iOS/Web según tu plataforma

### Paso 2: Obtener las credenciales de Firebase

#### Para Android:
1. En Firebase Console, ve a Configuración del proyecto > Tus aplicaciones
2. Descarga el archivo `google-services.json`
3. Colócalo en: `android/app/google-services.json`
4. Edita `android/build.gradle` y agrega:
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.3.15'
   }
   ```
5. Edita `android/app/build.gradle` y agrega al final:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

#### Para iOS:
1. Descarga `GoogleService-Info.plist`
2. Colócalo en: `ios/Runner/GoogleService-Info.plist`

#### Para Web:
1. Obtén la configuración web de Firebase Console
2. Actualiza `lib/firebase_options.dart` con tus credenciales reales

### Paso 3: Actualizar firebase_options.dart

Reemplaza los valores `YOUR_*` en `lib/firebase_options.dart` con tus credenciales reales de Firebase.

O mejor aún, ejecuta:
```powershell
C:\Users\CRECOS\AppData\Local\Pub\Cache\bin\flutterfire.bat configure
```

Y selecciona tu proyecto para generar automáticamente el archivo con las credenciales correctas.

### Paso 4: Habilitar Firestore en Firebase Console

1. Ve a Firebase Console > Firestore Database
2. Haz clic en "Crear base de datos"
3. Selecciona modo de prueba (puedes cambiarlo después)
4. Elige una ubicación para tu base de datos

### Paso 5: Ejecutar la aplicación

```powershell
flutter run
```

## 📁 Estructura de Archivos Creados

```
lib/
├── main.dart                      # Actualizado con inicialización de Firebase
├── firebase_options.dart          # Configuración de Firebase (requiere credenciales)
└── services/
    └── firebase_service.dart      # Servicios de Firestore
```

## 🎯 Uso del FirebaseService

```dart
import 'package:tarealunestres/services/firebase_service.dart';

final firebaseService = FirebaseService();

// Agregar un producto
await firebaseService.addProduct({
  'name': 'Laptop',
  'price': 1500.00,
  'description': 'Laptop de alta gama',
  'stock': 10,
});

// Obtener productos (Stream)
firebaseService.getProducts().listen((snapshot) {
  for (var doc in snapshot.docs) {
    print(doc.data());
  }
});

// Actualizar producto
await firebaseService.updateProduct(productId, {
  'price': 1200.00,
  'stock': 8,
});

// Eliminar producto
await firebaseService.deleteProduct(productId);
```

## 🔐 Reglas de Seguridad de Firestore (Recomendadas para Desarrollo)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2025, 12, 31);
    }
  }
}
```

## ⚠️ IMPORTANTE

El archivo `firebase_options.dart` actualmente tiene valores de marcador de posición.
Debes ejecutar `flutterfire configure` o actualizar manualmente las credenciales antes de ejecutar la app.

## 📞 Soporte

Si tienes problemas:
1. Verifica que Firebase esté habilitado en la consola
2. Asegúrate de que las credenciales estén correctas
3. Revisa los logs de Flutter para errores específicos
