// FILE: lib/screens/details_screen.dart
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/global_data.dart'; // We need this to access 'myCart'

class ProductDetailsPage extends StatelessWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Column(
        children: [
          // Image
          SizedBox(
            height: 250,
            width: double.infinity,
            child: Image.asset(
              product.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),

          // Text Details
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  "\$${product.price.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                const Text("Description:", style: TextStyle(fontWeight: FontWeight.bold)),
                Text(product.description, style: TextStyle(fontSize: 16, color: Colors.grey[700])),
              ],
            ),
          ),

          const Spacer(),

          // Button
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  myCart.add(product); // Add to global list
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${product.title} added to cart!'), duration: const Duration(seconds: 1)),
                  );
                },
                child: const Text("ADD TO CART", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}