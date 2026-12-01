 import 'package:flutter/material.dart';

// Main function that starts the Flutter application.

void main() {
  runApp(const CatalogApp());
}

// Main application widget that sets the app theme and home page.

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Catalog',
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 255, 23, 209),
        useMaterial3: true,
      ),
      home: const CatalogHomePage(),
    );
  }
}


// Product model that stores the details of each catalog item.

class Product {
  final String name;
  final String brand;
  final String category;
  final double price;
  final String image;

  const Product({
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.image,
  });
}

// List containing the products displayed in the catalog.

const List<Product> products = [
  Product(
    name: 'Tune 770NC',
    brand: 'JBL',
    category: 'Headphones',
    price: 4999,
    image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600',
  ),
  Product(
    name: 'Wireless Headphones',
    brand: 'Sony',
    category: 'Headphones',
    price: 3499,
    image: 'https://images.unsplash.com/photo-1546435770-a3e426bf472b?w=600',
  ),
  Product(
    name: 'Smartphone',
    brand: 'Samsung',
    category: 'Phones',
    price: 15999,
    image: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=600',
  ),
  Product(
    name: 'iPhone',
    brand: 'Apple',
    category: 'Phones',
    price: 45999,
    image: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=600',
  ),
  Product(
    name: 'Smart Watch',
    brand: 'Samsung',
    category: 'Accessories',
    price: 6999,
    image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600',
  ),
  Product(
    name: 'Wireless Earbuds',
    brand: 'Apple',
    category: 'Accessories',
    price: 8999,
    image: 'https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1?w=600',
  ),
];


// Home page that displays the product catalog in a grid layout.

class CatalogHomePage extends StatelessWidget {
  const CatalogHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text(
          'My Catalog',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.indigo,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Discover Your Favorites',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Explore our collection of gadgets and accessories.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Text(
              'Featured Products',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(

            // Builds product cards dynamically using the products list.
            
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 2,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          child: Image.network(
                            product.image,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 45,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.brand,
                              style: const TextStyle(
                                color: Colors.indigo,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.category,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                              ),
                            const SizedBox(height: 8),
                            Text(
                              '₱${product.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.indigo,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}