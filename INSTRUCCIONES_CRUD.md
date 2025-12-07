# 🔥 Sistema CRUD con Firebase Firestore - Instrucciones de Uso

## ✅ Operaciones CRUD Implementadas

Este proyecto tiene un sistema **completo y funcional** de operaciones CRUD:

### 1. ✅ CREATE (Crear Productos)
### 2. ✅ READ (Leer Productos en tiempo real)
### 3. ✅ UPDATE (Actualizar Productos)
### 4. ✅ DELETE (Eliminar Productos)

---

## 🚀 Cómo Ejecutar la Aplicación

### Paso 1: Instalar Dependencias
```powershell
flutter pub get
```

### Paso 2: Ejecutar la Aplicación
```powershell
flutter run
```

---

## 📱 Cómo Usar las Operaciones CRUD

### Acceso a la Gestión de Productos

1. **Iniciar la app** → Se abre la pantalla de login
2. **Iniciar sesión** (o registrarse si es nuevo usuario)
3. **Abrir menú lateral** (icono ☰ en la esquina superior izquierda)
4. **Seleccionar "Gestión de Productos"**

---

## 🎯 Operaciones Disponibles

### ➕ CREAR un Producto Nuevo

1. En la pantalla de "Gestión de Productos"
2. Presiona el botón flotante **"+ Nuevo Producto"**
3. Completa el formulario:
   - **Nombre**: Nombre del producto
   - **Descripción**: Descripción detallada
   - **Precio**: Precio en números (ej: 899.99)
   - **Categoría**: Selecciona (Smartphones, Laptops, Tablets, Accesorios)
   - **Calificación**: Entre 0.0 y 5.0
   - **Disponible**: Activa/Desactiva el switch
4. Presiona **"Agregar"**
5. ✅ El producto aparece inmediatamente en la lista

---

### 📖 LEER Productos (Automático)

- La lista de productos se **actualiza en tiempo real**
- **No necesitas refrescar** manualmente
- Los cambios se reflejan **instantáneamente**
- Puedes ver:
  - Nombre del producto
  - Descripción
  - Precio
  - Categoría
  - Calificación
  - Disponibilidad

---

### ✏️ ACTUALIZAR un Producto

1. En la lista de productos, busca el producto a editar
2. Presiona el **icono de lápiz (✏️)** en la tarjeta del producto
3. Se abre el formulario con los datos actuales
4. **Modifica** los campos que desees cambiar
5. Presiona **"Actualizar"**
6. ✅ Los cambios se guardan y se reflejan inmediatamente

---

### 🗑️ ELIMINAR un Producto

1. En la lista de productos, busca el producto a eliminar
2. Presiona el **icono de basura (🗑️)** en la tarjeta del producto
3. Confirma la eliminación en el diálogo
4. Presiona **"Eliminar"**
5. ✅ El producto se elimina de Firebase y desaparece de la lista

---

## 📂 Archivos Clave del Proyecto

### Modelo de Datos
- **`lib/models/product.dart`** - Clase Product con serialización Firebase

### Servicio de Firebase
- **`lib/services/firebase_service.dart`** - Todas las operaciones CRUD

### Pantallas
- **`lib/screens/product_management_screen.dart`** - Pantalla principal de CRUD
- **`lib/screens/home_screen.dart`** - Pantalla principal con menú
- **`lib/screens/login_screen.dart`** - Pantalla de inicio de sesión

---

## 🔍 Características Implementadas

### ✅ Validación de Datos
- Campos obligatorios verificados
- Validación de tipos de datos
- Mensajes de error claros

### ✅ UI/UX Profesional
- Diseño Material Design
- Colores consistentes (morado/purple theme)
- Iconos descriptivos
- Estados de carga (loading)
- Estados vacíos informativos
- Confirmaciones visuales (SnackBars)

### ✅ Manejo de Errores
- Try-catch en todas las operaciones
- Mensajes de error al usuario
- Recuperación elegante de fallos

### ✅ Tiempo Real
- StreamBuilder para actualizaciones automáticas
- Sin necesidad de refresh manual
- Sincronización instantánea

---

## 🔥 Estructura de Firebase

### Colección: `products`

Cada documento tiene:
```json
{
  "name": "Samsung Galaxy S24",
  "description": "Smartphone de última generación",
  "price": 899.99,
  "category": "Smartphones",
  "imageIcon": "📱",
  "rating": 4.8,
  "isAvailable": true
}
```

---

## ✅ Verificación del Código

### Estado del Código
- ✅ **Sin errores de compilación**
- ✅ **Sin warnings**
- ✅ **Código formateado**
- ✅ **Buenas prácticas**

### Operaciones Verificadas
- ✅ **CREATE** funciona correctamente
- ✅ **READ** con tiempo real funciona
- ✅ **UPDATE** actualiza datos correctamente
- ✅ **DELETE** elimina sin problemas

---

## 📝 Ejemplo de Uso Completo

### Caso de Uso: Agregar y Gestionar un Producto

```
1. Abrir app → Login
2. Menú ☰ → "Gestión de Productos"
3. Botón "+" → Nuevo Producto
4. Llenar formulario:
   - Nombre: "Samsung Galaxy S24"
   - Descripción: "Smartphone premium"
   - Precio: 899.99
   - Categoría: Smartphones
   - Rating: 4.8
   - Disponible: Sí
5. Clic en "Agregar"
6. ✅ Producto creado y visible en la lista
7. Clic en ✏️ para editar
8. Cambiar precio a 799.99
9. Clic en "Actualizar"
10. ✅ Precio actualizado
11. Clic en 🗑️ para eliminar
12. Confirmar eliminación
13. ✅ Producto eliminado
```

---

## 🎓 Conceptos de Firebase Implementados

### Firestore Operations
- ✅ **Collection Reference** - Referencia a colección
- ✅ **Add Document** - Agregar documento
- ✅ **Get Documents** - Obtener documentos
- ✅ **Stream Snapshots** - Escuchar cambios en tiempo real
- ✅ **Update Document** - Actualizar documento
- ✅ **Delete Document** - Eliminar documento

### Data Serialization
- ✅ **toMap()** - Convertir objeto a Map para Firebase
- ✅ **fromMap()** - Crear objeto desde Map de Firebase
- ✅ **Document ID handling** - Manejo correcto de IDs

---

## 🔐 Seguridad

### Recomendaciones de Reglas de Firestore

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /products/{productId} {
      // Lectura pública
      allow read: if true;
      
      // Escritura solo para usuarios autenticados
      allow write: if request.auth != null;
    }
  }
}
```

---

## ✅ Resumen

Este proyecto implementa **todas las operaciones CRUD** de manera:

- ✅ **Funcional** - Todo funciona sin errores
- ✅ **Completa** - Todas las operaciones implementadas
- ✅ **Profesional** - UI/UX de calidad
- ✅ **Segura** - Manejo de errores robusto
- ✅ **En tiempo real** - Actualizaciones instantáneas

**El código está listo para usar y demostrar.**
