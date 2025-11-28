# TechStore - Tienda de Electrónica 📱💻

Aplicación Flutter completa para una tienda de productos electrónicos con diseño moderno y funcionalidades avanzadas.

## 🚀 Características Implementadas

### ✅ Funcionalidades Principales

1. **Inicio de Sesión** 🔐
   - Pantalla de login con validación de formulario
   - Campos: Nombre, Correo Electrónico, Contraseña
   - Validación de correo y contraseña
   - Navegación al registro de usuarios

2. **Registro de Clientes** 📝
   - Formulario completo con los siguientes campos:
     - ✓ Cédula (validación numérica)
     - ✓ Nombre completo
     - ✓ Correo Electrónico
     - ✓ Dirección
     - ✓ Teléfono (validación numérica)
     - ✓ Ciudad
     - ✓ Contraseña (con mostrar/ocultar)
   - Validación completa de todos los campos
   - Mensaje de confirmación exitosa

3. **ListView de Productos** 📱
   - Lista completa de productos electrónicos
   - Tarjetas con diseño atractivo
   - Categorías: Smartphones, Laptops, Tablets, Accesorios
   - Información detallada de cada producto:
     - Nombre
     - Descripción
     - Precio
     - Rating (calificación)
     - Icono representativo
     - Estado de disponibilidad

4. **TabBar con Categorías** 📂
   - Navegación por pestañas
   - Categorías implementadas:
     - 🔹 Todos
     - 📱 Smartphones
     - 💻 Laptops
     - 📱 Tablets
     - 🎧 Accesorios
   - Iconos personalizados por categoría
   - Filtrado automático de productos

5. **Características Adicionales** ⭐
   - Menú lateral (Drawer) con opciones de navegación
   - Detalles del producto en modal
   - Añadir productos al carrito
   - Marcar productos como favoritos
   - Diseño responsivo y moderno
   - Tema personalizado con colores púrpura

## 📦 Productos Disponibles

### Smartphones
- Samsung Galaxy S24
- iPhone 15 Pro
- Xiaomi 14 Pro
- Google Pixel 8

### Laptops
- MacBook Pro M3
- Dell XPS 15
- HP Pavilion Gaming
- Lenovo ThinkPad X1

### Tablets
- iPad Air M2
- Samsung Galaxy Tab S9
- Amazon Fire HD 10

### Accesorios
- AirPods Pro 2
- Samsung Galaxy Buds2
- Apple Watch Series 9
- Logitech MX Master 3
- Teclado Mecánico RGB
- Webcam Logitech C920

## 🎨 Diseño

- **Tema de colores**: Púrpura (#7E57C2) con gradientes
- **Fondo**: Lavanda claro (#E8DEF8)
- **Tipografía**: Material Design
- **Iconos**: Material Icons
- **Componentes**: Material Design 3

## 📱 Estructura del Proyecto

```
lib/
├── main.dart                     # Punto de entrada de la app
├── models/
│   └── product.dart             # Modelo de datos de productos
└── screens/
    ├── login_screen.dart        # Pantalla de inicio de sesión
    ├── register_screen.dart     # Pantalla de registro
    ├── home_screen.dart         # Pantalla principal con TabBar
    └── product_list_screen.dart # Lista de productos con ListView
```

## 🔧 Instalación y Ejecución

### Requisitos Previos
- Flutter SDK (versión 3.9.2 o superior)
- Android Studio o VS Code con extensiones de Flutter
- Emulador Android o dispositivo físico

### Pasos para ejecutar

1. **Clonar el repositorio o abrir el proyecto**
   ```bash
   cd tarealunestres
   ```

2. **Obtener dependencias**
   ```bash
   flutter pub get
   ```

3. **Verificar dispositivos disponibles**
   ```bash
   flutter devices
   ```

4. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

   O presiona **F5** en VS Code

## 🎯 Flujo de Navegación

```
Inicio (Login) 
    ├─→ Registro de Cliente
    │   └─→ Home (después de registrarse)
    └─→ Home (después de iniciar sesión)
        ├─→ Tab: Todos los productos
        ├─→ Tab: Smartphones
        ├─→ Tab: Laptops
        ├─→ Tab: Tablets
        ├─→ Tab: Accesorios
        └─→ Menú Lateral
            ├─→ Inicio
            ├─→ Mis Pedidos
            ├─→ Favoritos
            ├─→ Perfil
            ├─→ Configuración
            ├─→ Ayuda
            └─→ Cerrar Sesión
```

## 🧪 Validaciones Implementadas

### Login
- ✅ Campo nombre no puede estar vacío
- ✅ Email debe contener @
- ✅ Contraseña mínimo 6 caracteres

### Registro
- ✅ Cédula: mínimo 8 dígitos, solo números
- ✅ Nombre completo: mínimo 3 caracteres
- ✅ Email: formato válido con @ y .
- ✅ Dirección: campo obligatorio
- ✅ Teléfono: mínimo 10 dígitos, solo números
- ✅ Ciudad: campo obligatorio
- ✅ Contraseña: mínimo 6 caracteres

## 📸 Capturas de Pantalla

La aplicación incluye:
- Pantalla de login con diseño moderno
- Formulario de registro completo
- Lista de productos en tarjetas
- Navegación por pestañas
- Detalles de productos en modal
- Menú lateral con opciones

## 🛠️ Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo
- **Dart**: Lenguaje de programación
- **Material Design 3**: Sistema de diseño
- **StatefulWidget**: Para manejo de estado
- **Navigator**: Para navegación entre pantallas
- **Forms**: Para validación de formularios

## 👨‍💻 Desarrollo

El proyecto está completamente funcional y listo para ejecutar en:
- ✅ Android (Emulador y dispositivos físicos)
- ✅ iOS (con macOS y Xcode)
- ✅ Web
- ✅ Windows
- ✅ Linux
- ✅ macOS

## 📝 Notas Importantes

- Los datos de productos son estáticos (hardcoded) para demostración
- El login/registro es simulado (no hay backend real)
- Los productos se filtran correctamente por categorías
- Todas las validaciones están implementadas
- El diseño es responsivo y funciona en diferentes tamaños de pantalla

## 🎓 Cumplimiento de Requisitos

✅ **ListView**: Implementado en `product_list_screen.dart`
✅ **TabBar y AppBar**: Implementado en `home_screen.dart`
✅ **Inicio de Sesión**: Implementado en `login_screen.dart`
✅ **Formulario de Registro**: Implementado en `register_screen.dart` con todos los campos solicitados
✅ **Tipo de Negocio**: Tienda de Electrónica (TM8 adaptado a productos electrónicos modernos)
✅ **Diseño Atractivo**: Tema moderno con gradientes y colores consistentes

---

**¡Aplicación lista para usar y presentar! 🎉**
