import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  CartProvider() {
    _loadCart(); // Load saved cart on provider creation
  }

  // ✅ Add item with quantity support
  void addItem(Map<String, dynamic> product) {
    int index = _items.indexWhere((item) => item['title'] == product['title']);

    if (index >= 0) {
      _items[index]['quantity'] += product['quantity']; // Merge quantity
    } else {
      _items.add({
        ...product,
        'quantity': product['quantity'], // Ensure it's included
      });
    }

    _saveCart();
    notifyListeners();
  }

  // ✅ Remove a product
  void removeItem(Map<String, dynamic> product) {
    _items.removeWhere((item) => item['title'] == product['title']);
    _saveCart();
    notifyListeners();
  }

  // ✅ Clear full cart
  void clearCart() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }

  // ✅ Update quantity for specific product
  void updateQuantity(String title, int newQuantity) {
    final index = _items.indexWhere((item) => item['title'] == title);
    if (index >= 0 && newQuantity > 0) {
      _items[index]['quantity'] = newQuantity;
      _saveCart();
      notifyListeners();
    }
  }

  // ✅ Get total price (price * quantity)
  double get totalPrice {
    return _items.fold(0.0, (sum, item) {
      final price = item['price'] ?? 0;
      final quantity = item['quantity'] ?? 1;
      return sum + (price * quantity);
    });
  }

  int get itemCount => _items.length;

  // 🔁 SharedPreferences handling
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = jsonEncode(_items);
    await prefs.setString('cart_items', cartJson);
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString('cart_items');
    if (cartJson != null) {
      final List<dynamic> decoded = jsonDecode(cartJson);
      _items.clear();
      _items.addAll(decoded.cast<Map<String, dynamic>>());
      notifyListeners();
    }
  }
}
