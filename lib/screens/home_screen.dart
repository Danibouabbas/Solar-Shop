import 'package:flutter/material.dart';
import '../data/global_data.dart';
import '../models/product.dart'; // Import Model to use Product type
import 'details_screen.dart';
import 'cart_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. Variable to hold the currently selected category
  String selectedCategory = "All";

  // List of categories for our buttons
  final List<String> categories = ["All", "Panels", "Inverters", "Batteries", "Accessories"];

  @override
  Widget build(BuildContext context) {
    // Check screen width for responsive grid
    int columnsCount = MediaQuery.of(context).size.width > 600 ? 5 : 2;

    // 2. FILTER LOGIC:
    // If "All" is selected, show everything. Otherwise, filter by category name.
    List<Product> displayList = selectedCategory == "All"
        ? allProducts
        : allProducts.where((item) => item.category == selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Solar Shop"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CartPage()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // --- CATEGORY BUTTONS SECTION ---
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            height: 60, // Height of the button row
            child: ListView.builder(
              scrollDirection: Axis.horizontal, // Scroll sideways
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      // If selected, make it Orange. If not, make it Grey.
                      backgroundColor: isSelected ? Colors.orange : Colors.grey[300],
                      foregroundColor: isSelected ? Colors.white : Colors.black,
                      shape: const StadiumBorder(), // Rounded shape
                    ),
                    onPressed: () {
                      setState(() {
                        selectedCategory = category; // Update selection
                      });
                    },
                    child: Text(category),
                  ),
                );
              },
            ),
          ),

          // --- PRODUCT GRID SECTION ---
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridView.builder(
                itemCount: displayList.length, // Use the FILTERED list
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columnsCount,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final product = displayList[index]; // Get from FILTERED list
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProductDetailsPage(product: product)),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                              child: Image.asset(
                                product.imageUrl,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                                Text("\$${product.price}", style: const TextStyle(color: Colors.green)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}