 import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;

  const ProductTile({
    super.key,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: Image.asset(
          product.imageUrl,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          semanticLabel: product.name,
        ),
        title: Text(product.name),
        subtitle: Text(
          '₱${product.price.toStringAsFixed(2)}',
        ),
      ),
    );
  }
}
