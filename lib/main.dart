// File: main.dart
// Entry point aplikasi Flutter Tecno Shop

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'screens/products_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Tecno Shop",
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
        ),
        home: const ProductsScreen(),
        routes: {
          '/cart': (ctx) => const CartScreen(),
        },
      ),
    );
  }
}
