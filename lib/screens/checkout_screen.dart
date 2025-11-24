import 'package:flutter/material.dart';
import '../data/global_data.dart';
import 'home_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  // 1. Keys identify the form so we can validate it (check if empty)
  final _formKey = GlobalKey<FormState>();

  // 2. Controllers allow us to get the text the user typed
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();

  void placeOrder() {
    // Validate returns true if all fields are filled correctly
    if (_formKey.currentState!.validate()) {

      // Clear the cart
      setState(() {
        myCart.clear();
      });

      // Show Success Message
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Order Successful!"),
          content: Text("Thank you, ${nameController.text}.\nWe will ship to: ${addressController.text}"),
          actions: [
            TextButton(
              onPressed: () {
                // Close Dialog and Go back to Home, removing all previous screens
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                      (route) => false,
                );
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text("Enter your details", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              // Name Field
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter your name';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Address Field
              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(labelText: "Shipping Address", border: OutlineInputBorder()),
                maxLines: 3, // Make it taller
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter your address';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Phone Field
              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: "Phone Number", border: OutlineInputBorder()),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter your phone number';
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  onPressed: placeOrder,
                  child: const Text("CONFIRM ORDER", style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}