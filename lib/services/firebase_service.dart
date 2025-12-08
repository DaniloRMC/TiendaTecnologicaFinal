import 'package:cloud_firestore/cloud_firestore.dart';

// Servicio para interactuar con Firebase Firestore
class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Referencia a la colección de productos
  CollectionReference get productsCollection =>
      _firestore.collection('products');

  // Referencia a la colección de usuarios
  CollectionReference get usersCollection => _firestore.collection('users');

  // Agregar un producto
  Future<void> addProduct(Map<String, dynamic> productData) async {
    try {
      await productsCollection.add(productData);
    } catch (e) {
      throw Exception('Error al agregar producto: $e');
    }
  }

  // Obtener todos los productos
  Stream<QuerySnapshot> getProducts() {
    return productsCollection.snapshots();
  }

  // Obtener un producto por ID
  Future<DocumentSnapshot> getProductById(String productId) async {
    try {
      return await productsCollection.doc(productId).get();
    } catch (e) {
      throw Exception('Error al obtener producto: $e');
    }
  }

  // Actualizar un producto
  Future<void> updateProduct(
    String productId,
    Map<String, dynamic> productData,
  ) async {
    try {
      await productsCollection.doc(productId).update(productData);
    } catch (e) {
      throw Exception('Error al actualizar producto: $e');
    }
  }

  // Eliminar un producto
  Future<void> deleteProduct(String productId) async {
    try {
      await productsCollection.doc(productId).delete();
    } catch (e) {
      throw Exception('Error al eliminar producto: $e');
    }
  }

  // Agregar un usuario
  Future<void> addUser(String userId, Map<String, dynamic> userData) async {
    try {
      await usersCollection.doc(userId).set(userData);
    } catch (e) {
      throw Exception('Error al agregar usuario: $e');
    }
  }

  // Obtener un usuario por ID
  Future<DocumentSnapshot> getUserById(String userId) async {
    try {
      return await usersCollection.doc(userId).get();
    } catch (e) {
      throw Exception('Error al obtener usuario: $e');
    }
  }

  // Actualizar un usuario
  Future<void> updateUser(String userId, Map<String, dynamic> userData) async {
    try {
      await usersCollection.doc(userId).update(userData);
    } catch (e) {
      throw Exception('Error al actualizar usuario: $e');
    }
  }
}
