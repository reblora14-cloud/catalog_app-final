 import 'package:flutter/material.dart';
import 'models/product.dart';
import 'widgets/product_card.dart';

void main() {
  runApp(const CatalogApp());
}

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catalog App',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const CatalogHomePage(),
    );
  }
}

class CatalogHomePage extends StatelessWidget {
  const CatalogHomePage({super.key});

  final List<Product> products = const [
    Product(
  name: 'JBL Tune 770NC',
  description: 'Wireless over-ear headphones with noise cancelling.',
  price: 7399.00,
  imageUrl: 'assets/jbl_headphone.png',
  category: 'Electronics',
),
  
    Product(
      name: 'Smart Watch',
      description: 'Modern smart watch',
      price: 1899.00,
      imageUrl: 'https://picsum.photos/300/300?2',
      category: 'Accessories',
    ),
    Product(
      name: 'Backpack',
      description: 'Everyday school backpack',
      price: 899.00,
      imageUrl: 'https://picsum.photos/300/300?3',
      category: 'Bags',
    ),
    Product(
      name: 'Sneakers',
      description: 'Comfortable everyday sneakers',
      price: 1599.00,
      imageUrl: 'https://picsum.photos/300/300?4',category: 'Shoes',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Catalog'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            return ProductCard(
              product: products[index],
            );
          },
        ),
      ),
    );
  }
}