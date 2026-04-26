import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:foodorder/data/models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  List<CartItem> get cartItems => _items.values.toList();

  int get itemCount => _items.length;

  Future<void> addToCartItem(CartItem item, String userId) async {
    try {
      if (_items.containsKey(item.id)) {
        await firebaseFirestore
            .collection('users')
            .doc(userId)
            .collection('cart')
            .doc(item.id)
            .update(item.toMap());
      } else {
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
      debugPrint("Error adding to cart: $e");
    }
  }

  Future<void> fetchCartData() async {
    try {
      String? userId = auth.currentUser?.uid;
      if (userId == null) return;

      CollectionReference cartRef = firebaseFirestore
          .collection('users')
          .doc(userId)
          .collection('cart');

      _items.clear();
      QuerySnapshot snapshot = await cartRef.get();
      for (var doc in snapshot.docs) {
        _items[doc.id] = CartItem.fromMap(doc.data() as Map<String, dynamic>);
      }
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching cart data: $e");
    }
  }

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

  double get totalPrice {
    return _items.entries.fold(0, (total, entry) {
      final item = entry.value;
      return total + (item.price * item.quantity);
    });
  }

  Future<void> clearCart() async {
    _items.clear();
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
