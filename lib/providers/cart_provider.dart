// File: providers/cart_provider.dart
// Provider untuk mengatur state keranjang belanja
// Menggunakan ChangeNotifier agar bisa update UI secara realtime

import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  // Menyimpan data keranjang dalam Map
  // key: productId, value: CartItem
  Map<String, CartItem> _items = {};

  // Getter untuk ambil semua item
  Map<String, CartItem> get items {
    return {..._items}; // spread operator, biar aman dari modifikasi luar
  }

  // Getter untuk hitung jumlah item total
  int get itemCount {
    return _items.length;
  }

  // Getter untuk total harga semua barang
  double get totalAmount {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  // Method untuk menambahkan produk ke keranjang
  void addItem(String productId, String title, double price) {
    if (_items.containsKey(productId)) {
      // Jika produk sudah ada, update quantity
      _items.update(
        productId,
        (existingItem) => existingItem.copyWith(
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      // Jika produk belum ada, tambah baru
      _items.putIfAbsent(
        productId,
        () => CartItem(
          id: DateTime.now().toString(),
          title: title,
          quantity: 1,
          price: price,
        ),
      );
    }
    notifyListeners(); // memberi tahu UI kalau ada perubahan
  }

  // Method untuk menghapus item dari keranjang
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // Method untuk menghapus satu unit saja (decrease quantity)
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingItem) => existingItem.copyWith(
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  // Method untuk clear keranjang
  void clear() {
    _items = {};
    notifyListeners();
  }
}
