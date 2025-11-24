// FILE: lib/data/global_data.dart
import '../models/product.dart';

final List<Product> allProducts = [
  Product(
    title: "Monocrystalline Solar Panel 400W",
    price: 250.00,
    description: "High efficiency monocrystalline solar panel. Durable aluminum frame, weather-resistant, and perfect for residential rooftops.",
    // Real Image of a solar panel
    imageUrl: "assets/images/panel.png",
    category: "Panels",
  ),
  Product(
    title: "Hybrid Inverter 5kW",
    price: 850.00,
    description: "Smart Hybrid Inverter. Manages power from solar panels and batteries seamlessly. Pure sine wave output.",
    // Image of an electrical inverter/box
    imageUrl:  "assets/images/inverter.png",
    category: "Inverters",
  ),
  Product(
    title: "Lithium Iron Battery 200Ah",
    price: 450.00,
    description: "Long-life LiFePO4 battery. Perfect for off-grid systems with 4000+ cycle life.",
    // Image of a battery bank
    imageUrl: "assets/images/lithium.png",
    category: "Batteries",
  ),
  Product(
    title: "MPPT Charge Controller",
    price: 120.00,
    description: "MPPT technology tracks the maximum power point of solar panels to charge batteries 30% faster.",
    // Image of electronic controller
    imageUrl: "assets/images/in.jpeg",
    category: "Inverters",
  ),
  Product(
    title: "Roof Mounting Brackets",
    price: 50.00,
    description: "Heavy-duty aluminum Z-brackets for mounting panels to roofs, boats, or RVs.",
    // Image of metal parts
    imageUrl: "assets/images/1.jpeg",
    category: "Accessories",
  ),
  Product(
    title: "MC4 Solar Connectors",
    price: 15.00,
    description: "IP67 Waterproof connectors (Male & Female) for connecting solar cables safely.",
    // Image of cables/wires
    imageUrl: "assets/images/tn.jpeg",
    category: "Accessories",
  ),
];

List<Product> myCart = [];