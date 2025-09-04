/// File: product.dart
/// Model data untuk sebuah produk dalam aplikasi belanja mini.
/// Model ini akan dipakai di layar produk dan juga ketika dimasukkan ke keranjang.

class Product {
  /// id unik produk (misalnya 'p1', 'p2', dll)
  final String id;

  /// nama produk, contoh: "Laptop Gaming"
  final String name;

  /// harga produk (dalam rupiah, tanpa desimal untuk sederhana)
  final int price;

  /// url gambar produk (kita pakai link online agar gampang)
  final String imageUrl;

  /// deskripsi singkat produk
  final String description;

  /// constructor const agar bisa bikin list dummy data dengan efisien
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

  /// method helper: konversi Product ke Map (berguna kalau nanti mau simpan ke database)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'description': description,
    };
  }

  /// factory constructor: bikin Product dari Map (berguna untuk data dari API/DB)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      price: map['price'] ?? 0,
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
    );
  }

  /// method toString: untuk debugging (biar gampang print object)
  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price)';
  }
}

/// Data dummy produk (biar UI kita ada konten saat testing)
/// Normalnya data ini bisa diambil dari API atau database.
const List<Product> dummyProducts = [
  Product(
    id: 'p1',
    name: 'Laptop Gaming',
    price: 15000000,
    imageUrl:
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500',
    description: 'Laptop gaming dengan performa tinggi, cocok untuk e-sport.',
  ),
  Product(
    id: 'p2',
    name: 'Headset Wireless',
    price: 750000,
    imageUrl:
        'https://images.unsplash.com/photo-1583225272828-9b7a2c7f62db?w=500',
    description: 'Headset tanpa kabel dengan kualitas suara premium.',
  ),
  Product(
    id: 'p3',
    name: 'Keyboard Mechanical',
    price: 1200000,
    imageUrl:
        'https://images.unsplash.com/photo-1593642532973-d31b6557fa68?w=500',
    description: 'Keyboard mechanical RGB dengan switch biru.',
  ),
  Product(
    id: 'p4',
    name: 'Smartphone 5G',
    price: 9000000,
    imageUrl:
        'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500',
    description: 'Smartphone canggih dengan konektivitas 5G terbaru.',
  ),
];
