import 'package:flutter/material.dart';
import '../dp/DBHelper.dart';
import '../model/PizzaItem.dart';
import '../service/service.storage/firebase_database_cart.dart';
import 'details.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final DBHelper db = DBHelper();
  final firebaseStore = FirebaseCart.instance;

  // Changed to List<Map> to hold the 'quantity' data from the database
  List<Map<String, dynamic>> Pizzzas = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  Future<void> loadCart() async {
    // FIXED: Calling the static method from DBHelper
    final data = await DBHelper.getRawCartItems();
    if (!mounted) return;
    setState(() {
      Pizzzas = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Your Cart", style: TextStyle(color: Colors.white)),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : Pizzzas.isEmpty
          ? const Center(
        child: Text("Cart is empty",
            style: TextStyle(color: Colors.white70, fontSize: 18)),
      )
          : ListView.builder(
        itemCount: Pizzzas.length,
        itemBuilder: (context, index) {
          // Now 'data' is defined from the list entry
          final data = Pizzzas[index];

          // Convert the map back to a PizzaItem for navigation and image/title access
          final item = PizzaItem.fromMap(data);

          final int qty = data['quantity'] ?? 1;
          final double totalPrice = item.price * qty;

          return Card(
            color: const Color(0xFF1E1E1E),
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PizzaDetailsScreen(item: item)),
                ).then((_) => loadCart());
              },
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(item.image,
                    width: 50, height: 50, fit: BoxFit.cover),
              ),
              title: Text(item.title,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(
                "Qty: $qty | Total: \$${totalPrice.toStringAsFixed(2)}",
                style: const TextStyle(color: Colors.orange),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () async {
                  await firebaseStore.removePizza(item.id);
                  await DBHelper.removeFromCart(item.id);
                  loadCart();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}