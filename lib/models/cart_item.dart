// File: models/cart_item.dart
// Model data untuk item keranjang belanja
// Dibuat terpisah biar strukturnya rapi

class CartItem {
  final String id;        // ID unik setiap item (misal produk-1)
  final String title;     // Nama produk
  final int quantity;     // Jumlah item
  final double price;     // Harga satuan produk

  // Constructor wajib
  CartItem({
    required this.id,
    required this.title,
    required this.quantity,
    required this.price,
  });

  // Method untuk menghitung total harga item
  double get totalPrice {
    return price * quantity;
  }

  // Method untuk copy data (berguna kalau update quantity)
  CartItem copyWith({
    String? id,
    String? title,
    int? quantity,
    double? price,
  }) {
    return CartItem(
      id: id ?? this.id,
      title: title ?? this.title,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
    );
  }

  // Method buat debug
  @override
  String toString() {
    return 'CartItem(id: $id, title: $title, qty: $quantity, price: $price)';
  }
}
