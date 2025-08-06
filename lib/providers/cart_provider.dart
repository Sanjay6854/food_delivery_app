import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:food/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _cartKey = 'cart_items';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  CartProvider() {
    loadCartFromPrefs(); // Load cart on init
  }

  void addToCart(CartItem item) {
    final index = _items.indexWhere((element) => element.id == item.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(item);
    }
    saveCartToPrefs();
    notifyListeners();
  }

  void removeFromCart(String id) {
    _items.removeWhere((item) => item.id == id);
    saveCartToPrefs();
    notifyListeners();
  }

  void increaseQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].quantity++;
      saveCartToPrefs();
      notifyListeners();
    }
  }

  void decreaseQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1 && _items[index].quantity > 1) {
      _items[index].quantity--;
      saveCartToPrefs();
      notifyListeners();
    }
  }

  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  void clearCart() {
    _items.clear();
    saveCartToPrefs();
    notifyListeners();
  }

  // Save cart to SharedPreferences
  Future<void> saveCartToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = _items.map((item) => item.toMap()).toList();
    prefs.setString(_cartKey, jsonEncode(cartData));
  }

  // Load cart from SharedPreferences
  Future<void> loadCartFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString(_cartKey);
    if (cartString != null) {
      final List<dynamic> decodedList = jsonDecode(cartString);
      _items.clear();
      _items.addAll(decodedList.map((map) => CartItem.fromMap(map)).toList());
      notifyListeners();
    }
  }
}

