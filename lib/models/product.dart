class Product {
  final String? id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String imageIcon;
  final bool isAvailable;
  final double rating;

  Product({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageIcon,
    this.isAvailable = true,
    this.rating = 4.5,
  });

  // Convertir Product a Map para Firebase
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'imageIcon': imageIcon,
      'isAvailable': isAvailable,
      'rating': rating,
    };
  }

  // Crear Product desde Map de Firebase
  factory Product.fromMap(Map<String, dynamic> map, String id) {
    return Product(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      category: map['category'] ?? '',
      imageIcon: map['imageIcon'] ?? '📦',
      isAvailable: map['isAvailable'] ?? true,
      rating: (map['rating'] ?? 4.5).toDouble(),
    );
  }

  // Crear una copia del producto con valores actualizados
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? imageIcon,
    bool? isAvailable,
    double? rating,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageIcon: imageIcon ?? this.imageIcon,
      isAvailable: isAvailable ?? this.isAvailable,
      rating: rating ?? this.rating,
    );
  }
}

// Datos de ejemplo de productos electrónicos
class ProductData {
  static List<Product> getAllProducts() {
    return [
      // Smartphones
      Product(
        id: '1',
        name: 'Samsung Galaxy S24',
        description: 'Smartphone de última generación con pantalla AMOLED',
        price: 899.99,
        category: 'Smartphones',
        imageIcon: '📱',
        rating: 4.8,
      ),
      Product(
        id: '2',
        name: 'iPhone 15 Pro',
        description: 'iPhone con chip A17 Pro y cámara avanzada',
        price: 1199.99,
        category: 'Smartphones',
        imageIcon: '📱',
        rating: 4.9,
      ),
      Product(
        id: '3',
        name: 'Xiaomi 14 Pro',
        description: 'Teléfono con carga rápida y excelente cámara',
        price: 699.99,
        category: 'Smartphones',
        imageIcon: '📱',
        rating: 4.6,
      ),
      Product(
        id: '4',
        name: 'Google Pixel 8',
        description: 'Android puro con la mejor IA de Google',
        price: 799.99,
        category: 'Smartphones',
        imageIcon: '📱',
        rating: 4.7,
      ),

      // Laptops
      Product(
        id: '5',
        name: 'MacBook Pro M3',
        description: 'Laptop profesional con chip M3 y 16GB RAM',
        price: 2499.99,
        category: 'Laptops',
        imageIcon: '💻',
        rating: 4.9,
      ),
      Product(
        id: '6',
        name: 'Dell XPS 15',
        description: 'Laptop premium con pantalla 4K táctil',
        price: 1899.99,
        category: 'Laptops',
        imageIcon: '💻',
        rating: 4.7,
      ),
      Product(
        id: '7',
        name: 'HP Pavilion Gaming',
        description: 'Laptop gamer con RTX 4060 y 16GB RAM',
        price: 1299.99,
        category: 'Laptops',
        imageIcon: '💻',
        rating: 4.5,
      ),
      Product(
        id: '8',
        name: 'Lenovo ThinkPad X1',
        description: 'Laptop empresarial ligera y resistente',
        price: 1599.99,
        category: 'Laptops',
        imageIcon: '💻',
        rating: 4.6,
      ),

      // Tablets
      Product(
        id: '9',
        name: 'iPad Air M2',
        description: 'Tablet con chip M2 y pantalla Liquid Retina',
        price: 599.99,
        category: 'Tablets',
        imageIcon: '📱',
        rating: 4.8,
      ),
      Product(
        id: '10',
        name: 'Samsung Galaxy Tab S9',
        description: 'Tablet Android premium con S Pen incluido',
        price: 749.99,
        category: 'Tablets',
        imageIcon: '📱',
        rating: 4.7,
      ),
      Product(
        id: '11',
        name: 'Amazon Fire HD 10',
        description: 'Tablet económica ideal para entretenimiento',
        price: 149.99,
        category: 'Tablets',
        imageIcon: '📱',
        rating: 4.3,
      ),

      // Accesorios
      Product(
        id: '12',
        name: 'AirPods Pro 2',
        description: 'Auriculares inalámbricos con cancelación de ruido',
        price: 249.99,
        category: 'Accesorios',
        imageIcon: '🎧',
        rating: 4.8,
      ),
      Product(
        id: '13',
        name: 'Samsung Galaxy Buds2',
        description: 'Auriculares TWS con gran calidad de audio',
        price: 129.99,
        category: 'Accesorios',
        imageIcon: '🎧',
        rating: 4.5,
      ),
      Product(
        id: '14',
        name: 'Apple Watch Series 9',
        description: 'Smartwatch con monitoreo avanzado de salud',
        price: 429.99,
        category: 'Accesorios',
        imageIcon: '⌚',
        rating: 4.9,
      ),
      Product(
        id: '15',
        name: 'Logitech MX Master 3',
        description: 'Mouse inalámbrico ergonómico premium',
        price: 99.99,
        category: 'Accesorios',
        imageIcon: '🖱️',
        rating: 4.8,
      ),
      Product(
        id: '16',
        name: 'Teclado Mecánico RGB',
        description: 'Teclado gaming con switches mecánicos',
        price: 149.99,
        category: 'Accesorios',
        imageIcon: '⌨️',
        rating: 4.6,
      ),
      Product(
        id: '17',
        name: 'Webcam Logitech C920',
        description: 'Cámara web Full HD 1080p para streaming',
        price: 79.99,
        category: 'Accesorios',
        imageIcon: '📷',
        rating: 4.7,
      ),
    ];
  }

  static List<Product> getProductsByCategory(String category) {
    return getAllProducts()
        .where((product) => product.category == category)
        .toList();
  }

  static List<String> getCategories() {
    return ['Todos', 'Smartphones', 'Laptops', 'Tablets', 'Accesorios'];
  }
}
