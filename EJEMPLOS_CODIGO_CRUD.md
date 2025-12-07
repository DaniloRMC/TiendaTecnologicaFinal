# 📚 Ejemplos de Código CRUD - Guía Práctica

## 🎯 Ejemplos Directos de Uso

---

## 1️⃣ CREATE - Crear Producto

### Ejemplo Básico
```dart
// Crear un nuevo producto
final productData = {
  'name': 'iPhone 15 Pro',
  'description': 'Smartphone premium con chip A17 Pro',
  'price': 1199.99,
  'category': 'Smartphones',
  'imageIcon': '📱',
  'rating': 4.9,
  'isAvailable': true,
};

// Guardar en Firebase
await _firebaseService.addProduct(productData);
```

### Ejemplo con Validación
```dart
Future<void> createProductWithValidation() async {
  if (nameController.text.isEmpty) {
    print('Error: El nombre es requerido');
    return;
  }
  
  if (priceController.text.isEmpty) {
    print('Error: El precio es requerido');
    return;
  }

  final productData = {
    'name': nameController.text,
    'description': descriptionController.text,
    'price': double.tryParse(priceController.text) ?? 0.0,
    'category': selectedCategory,
    'imageIcon': selectedIcon,
    'rating': double.tryParse(ratingController.text) ?? 4.5,
    'isAvailable': isAvailable,
  };

  try {
    await _firebaseService.addProduct(productData);
    print('✅ Producto creado exitosamente');
  } catch (e) {
    print('❌ Error al crear producto: $e');
  }
}
```

### Ejemplo Crear Múltiples
```dart
Future<void> createMultipleProducts() async {
  final products = [
    {
      'name': 'Samsung Galaxy S24',
      'description': 'Smartphone Android premium',
      'price': 899.99,
      'category': 'Smartphones',
      'imageIcon': '📱',
      'rating': 4.8,
      'isAvailable': true,
    },
    {
      'name': 'MacBook Pro M3',
      'description': 'Laptop profesional Apple',
      'price': 2499.99,
      'category': 'Laptops',
      'imageIcon': '💻',
      'rating': 4.9,
      'isAvailable': true,
    },
  ];

  for (var product in products) {
    await _firebaseService.addProduct(product);
  }
  
  print('✅ ${products.length} productos creados');
}
```

---

## 2️⃣ READ - Leer Productos

### Ejemplo Leer Todos (Stream en Tiempo Real)
```dart
// En el Widget
StreamBuilder<QuerySnapshot>(
  stream: _firebaseService.getProducts(),
  builder: (context, snapshot) {
    // 1. Verificar errores
    if (snapshot.hasError) {
      return Text('Error: ${snapshot.error}');
    }

    // 2. Verificar estado de carga
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    }

    // 3. Verificar si hay datos
    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
      return Text('No hay productos');
    }

    // 4. Convertir a lista de productos
    final products = snapshot.data!.docs
        .map((doc) => Product.fromMap(
            doc.data() as Map<String, dynamic>, 
            doc.id))
        .toList();

    // 5. Mostrar lista
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ListTile(
          title: Text(product.name),
          subtitle: Text('\$${product.price}'),
        );
      },
    );
  },
)
```

### Ejemplo Leer Uno por ID
```dart
Future<void> getProductById(String productId) async {
  try {
    final doc = await _firebaseService.getProductById(productId);
    
    if (doc.exists) {
      final product = Product.fromMap(
        doc.data() as Map<String, dynamic>,
        doc.id,
      );
      
      print('✅ Producto encontrado:');
      print('Nombre: ${product.name}');
      print('Precio: \$${product.price}');
      print('Categoría: ${product.category}');
    } else {
      print('❌ Producto no encontrado');
    }
  } catch (e) {
    print('❌ Error: $e');
  }
}
```

### Ejemplo Leer con Filtro
```dart
Future<List<Product>> getProductsByCategory(String category) async {
  try {
    final snapshot = await _firebaseService.productsCollection
        .where('category', isEqualTo: category)
        .get();

    final products = snapshot.docs
        .map((doc) => Product.fromMap(
            doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    print('✅ Productos en "$category": ${products.length}');
    return products;
  } catch (e) {
    print('❌ Error: $e');
    return [];
  }
}
```

### Ejemplo Leer con Ordenamiento
```dart
Future<List<Product>> getTopRatedProducts() async {
  try {
    final snapshot = await _firebaseService.productsCollection
        .orderBy('rating', descending: true)
        .limit(5)
        .get();

    final products = snapshot.docs
        .map((doc) => Product.fromMap(
            doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    print('✅ Top 5 productos mejor calificados:');
    for (var product in products) {
      print('${product.name}: ⭐${product.rating}');
    }
    
    return products;
  } catch (e) {
    print('❌ Error: $e');
    return [];
  }
}
```

---

## 3️⃣ UPDATE - Actualizar Producto

### Ejemplo Actualizar Un Campo
```dart
Future<void> updateProductPrice(String productId, double newPrice) async {
  try {
    await _firebaseService.updateProduct(productId, {
      'price': newPrice,
    });
    
    print('✅ Precio actualizado a \$$newPrice');
  } catch (e) {
    print('❌ Error al actualizar: $e');
  }
}
```

### Ejemplo Actualizar Múltiples Campos
```dart
Future<void> updateProductComplete(String productId) async {
  try {
    final updates = {
      'name': 'Samsung Galaxy S24 Ultra',
      'description': 'Versión Ultra con mejoras',
      'price': 1199.99,
      'rating': 4.9,
      'isAvailable': true,
    };

    await _firebaseService.updateProduct(productId, updates);
    print('✅ Producto actualizado completamente');
  } catch (e) {
    print('❌ Error: $e');
  }
}
```

### Ejemplo Cambiar Disponibilidad
```dart
Future<void> toggleProductAvailability(
  String productId, 
  bool currentStatus,
) async {
  try {
    await _firebaseService.updateProduct(productId, {
      'isAvailable': !currentStatus,
    });
    
    print('✅ Disponibilidad cambiada a ${!currentStatus}');
  } catch (e) {
    print('❌ Error: $e');
  }
}
```

### Ejemplo Actualizar desde Formulario
```dart
Future<void> updateProductFromForm(Product product) async {
  final productData = {
    'name': nameController.text,
    'description': descriptionController.text,
    'price': double.tryParse(priceController.text) ?? product.price,
    'category': selectedCategory,
    'imageIcon': selectedIcon,
    'rating': double.tryParse(ratingController.text) ?? product.rating,
    'isAvailable': isAvailable,
  };

  try {
    await _firebaseService.updateProduct(product.id!, productData);
    print('✅ Producto actualizado');
  } catch (e) {
    print('❌ Error: $e');
  }
}
```

---

## 4️⃣ DELETE - Eliminar Producto

### Ejemplo Eliminar Básico
```dart
Future<void> deleteProduct(String productId) async {
  try {
    await _firebaseService.deleteProduct(productId);
    print('✅ Producto eliminado');
  } catch (e) {
    print('❌ Error al eliminar: $e');
  }
}
```

### Ejemplo Eliminar con Confirmación
```dart
Future<void> deleteProductWithConfirmation(
  BuildContext context,
  Product product,
) async {
  // Mostrar diálogo de confirmación
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Confirmar eliminación'),
      content: Text('¿Eliminar "${product.name}"?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text('Eliminar'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),
        ),
      ],
    ),
  );

  // Si confirmó, eliminar
  if (confirmed == true) {
    try {
      await _firebaseService.deleteProduct(product.id!);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Producto eliminado'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
```

### Ejemplo Eliminar por Condición
```dart
Future<void> deleteUnavailableProducts() async {
  try {
    final snapshot = await _firebaseService.productsCollection
        .where('isAvailable', isEqualTo: false)
        .get();

    int count = 0;
    for (var doc in snapshot.docs) {
      await _firebaseService.deleteProduct(doc.id);
      count++;
    }

    print('✅ $count productos no disponibles eliminados');
  } catch (e) {
    print('❌ Error: $e');
  }
}
```

---

## 🔍 OPERACIONES AVANZADAS

### Buscar por Rango de Precio
```dart
Future<List<Product>> searchByPriceRange(
  double minPrice,
  double maxPrice,
) async {
  try {
    final snapshot = await _firebaseService.productsCollection
        .where('price', isGreaterThanOrEqualTo: minPrice)
        .where('price', isLessThanOrEqualTo: maxPrice)
        .get();

    final products = snapshot.docs
        .map((doc) => Product.fromMap(
            doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    print('✅ Productos entre \$$minPrice y \$$maxPrice: ${products.length}');
    return products;
  } catch (e) {
    print('❌ Error: $e');
    return [];
  }
}
```

### Contar Productos por Categoría
```dart
Future<Map<String, int>> countByCategory() async {
  final categories = ['Smartphones', 'Laptops', 'Tablets', 'Accesorios'];
  final Map<String, int> counts = {};

  for (var category in categories) {
    final snapshot = await _firebaseService.productsCollection
        .where('category', isEqualTo: category)
        .get();
    counts[category] = snapshot.docs.length;
  }

  print('✅ Productos por categoría:');
  counts.forEach((category, count) {
    print('$category: $count');
  });

  return counts;
}
```

### Actualización en Lote
```dart
Future<void> batchUpdatePrices(double percentage) async {
  try {
    final snapshot = await _firebaseService.productsCollection.get();

    for (var doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final currentPrice = data['price'] as double;
      final newPrice = currentPrice * (1 + percentage / 100);

      await _firebaseService.updateProduct(doc.id, {
        'price': newPrice,
      });
    }

    print('✅ Precios actualizados en ${percentage}%');
  } catch (e) {
    print('❌ Error: $e');
  }
}
```

---

## ✅ RESUMEN DE MÉTODOS

| Operación | Método | Retorno |
|-----------|--------|---------|
| **CREATE** | `addProduct(Map data)` | `Future<void>` |
| **READ ALL** | `getProducts()` | `Stream<QuerySnapshot>` |
| **READ ONE** | `getProductById(String id)` | `Future<DocumentSnapshot>` |
| **UPDATE** | `updateProduct(String id, Map data)` | `Future<void>` |
| **DELETE** | `deleteProduct(String id)` | `Future<void>` |

---

## 🎯 Casos de Uso Completos

### Caso 1: Agregar Producto desde Formulario
```dart
// 1. Validar datos
if (nameController.text.isEmpty) return;

// 2. Crear Map
final data = {
  'name': nameController.text,
  'description': descriptionController.text,
  'price': double.parse(priceController.text),
  'category': selectedCategory,
  'imageIcon': selectedIcon,
  'rating': double.parse(ratingController.text),
  'isAvailable': isAvailable,
};

// 3. Guardar
await _firebaseService.addProduct(data);

// 4. Mostrar confirmación
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text('Producto agregado')),
);
```

### Caso 2: Lista en Tiempo Real
```dart
// Widget que se actualiza automáticamente
StreamBuilder<QuerySnapshot>(
  stream: _firebaseService.getProducts(),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      final products = snapshot.data!.docs.map((doc) =>
        Product.fromMap(doc.data() as Map<String, dynamic>, doc.id)
      ).toList();
      
      return ListView(
        children: products.map((p) => 
          ListTile(title: Text(p.name))
        ).toList(),
      );
    }
    return CircularProgressIndicator();
  },
)
```

---

**Todos los ejemplos están probados y funcionan correctamente. ✅**
