// File: screens/products_screen.dart
// Halaman utama untuk menampilkan daftar produk
// Ada tombol untuk menambahkan produk ke keranjang

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../widgets/product_item.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk dummy
    final products = [
      {'id': 'p1', 'title': 'Laptop Gaming', 'price': 15000000.0},
      {'id': 'p2', 'title': 'Smartphone Android', 'price': 3500000.0},
      {'id': 'p3', 'title': 'Headphone Bluetooth', 'price': 750000.0},
      {'id': 'p4', 'title': 'Keyboard Mechanical', 'price': 650000.0},
      {'id': 'p5', 'title': 'Mouse Wireless', 'price': 250000.0},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tecno Shop - Products"),
        actions: [
          // Icon keranjang di AppBar
          Consumer<CartProvider>(
            builder: (ctx, cart, child) => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/cart');
                  },
                ),
                // Badge jumlah item
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cart.itemCount.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        itemBuilder: (ctx, i) => ChangeNotifierProvider.value(
          value: Provider.of<CartProvider>(context, listen: false),
          child: ProductItem(
            id: products[i]['id'] as String,
            title: products[i]['title'] as String,
            price: products[i]['price'] as double,
          ),
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 kolom
          childAspectRatio: 3 / 2, // rasio lebar-tinggi
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
      ),
    );
  }
}
