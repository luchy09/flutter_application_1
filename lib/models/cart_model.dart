import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String name;
  final double price;
  final String imagePath;
  final dynamic color;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    required this.color,
    this.quantity = 1,
  });
}

class CartModel extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  void addItem(CartItem newItem) {
    int index = _cartItems.indexWhere((item) => item.id == newItem.id);
    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(newItem);
    }
    notifyListeners();
  }

  void updateQuantity(String id, int delta) {
    int index = _cartItems.indexWhere((item) => item.id == id);
    if (index != -1) {
      _cartItems[index].quantity += delta;
      if (_cartItems[index].quantity <= 0) {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice =>
      _cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
}
