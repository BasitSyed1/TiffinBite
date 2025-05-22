import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import '../Models/CartItem.dart';

class CartProvider extends ChangeNotifier {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  // ✅ Public getter for cart items as a List (used in Details screen)
  List<CartItem> get cartItems => _items.values.toList();

  int get itemCount => _items.length;

  double _totalPrice = 0.0;

  Future<void> addToCartItem(CartItem item, String userId) async {
    try {
      if (_items.containsKey(item.id)) {
        // Item exists, update in Firebase
        await firebaseFirestore
            .collection('users')
            .doc(userId)
            .collection('cart')
            .doc(item.id)
            .update(item.toMap());
      } else {
        // New item, add to cart
        _items[item.id] = item;
        await firebaseFirestore
            .collection('users')
            .doc(userId)
            .collection('cart')
            .doc(item.id)
            .set(item.toMap());
      }

      notifyListeners();
    } catch (e) {
      print("Error adding to cart: $e");
    }
  }

  // ✅ Fetch cart data from Firebase
  Future<void> fetchCartData() async {
    try {
      String? userId = auth.currentUser?.uid;
      if (userId == null) return;

      CollectionReference cartRef =
      firebaseFirestore.collection('users').doc(userId).collection('cart');

      _items.clear();
      QuerySnapshot snapshot = await cartRef.get();
      for (var doc in snapshot.docs) {
        _items[doc.id] = CartItem.fromMap(doc.data() as Map<String, dynamic>);
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching cart data: $e");
    }
  }

  // ✅ Remove item from cart and Firebase
  Future<void> removeCartItem(String itemId, String userId) async {
    _items.remove(itemId);
    await firebaseFirestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(itemId)
        .delete();
    notifyListeners();
  }

  // ✅ Increase quantity
  void increment(String itemId, String userId) async {
    if (_items.containsKey(itemId)) {
      _items[itemId]!.quantity++;
      await firebaseFirestore
          .collection('users')
          .doc(userId)
          .collection('cart')
          .doc(itemId)
          .update({'quantity': _items[itemId]!.quantity});
      notifyListeners();
    }
  }

  // ✅ Decrease quantity or remove
  void decrement(String itemId, String userId) async {
    if (_items.containsKey(itemId) && _items[itemId]!.quantity > 1) {
      _items[itemId]!.quantity--;
      await firebaseFirestore
          .collection('users')
          .doc(userId)
          .collection('cart')
          .doc(itemId)
          .update({'quantity': _items[itemId]!.quantity});
      notifyListeners();
    } else if (_items.containsKey(itemId) && _items[itemId]!.quantity == 1) {
      removeCartItem(itemId, userId);
    }
  }

  // ✅ Total price calculation
  double get totalPrice {
    return _items.entries.fold(0, (sum, entry) {
      final item = entry.value;
      return sum + (item.price * item.quantity);
    });
  }

  // ✅ Clear cart locally and from Firestore
  Future<void> clearCart() async {
    _items.clear();
    _totalPrice = 0.0;
    notifyListeners();

    final userId = auth.currentUser?.uid;
    if (userId != null) {
      final cartCollection = firebaseFirestore
          .collection('users')
          .doc(userId)
          .collection('cart');

      final snapshot = await cartCollection.get();
      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
    }
  }
}
