import 'package:flutter/material.dart';
import '../service/service.storage/firebase_database_cart.dart';
import 'package:fp2/model/PizzaItem.dart';
import '../dp/DBHelper.dart';

class PizzaDetailsScreen extends StatefulWidget {
  final PizzaItem item;
  const PizzaDetailsScreen({super.key, required this.item});

  @override
  State<PizzaDetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<PizzaDetailsScreen> {
  final DBHelper db = DBHelper();
  final firebaseStore = FirebaseCart.instance;

  bool isInCart = false;

  @override
  void initState() {
    super.initState();
    checkCartStatus();
  }

  Future<void> checkCartStatus() async {
    // Corrected to use the item id and the firebase/local check
    final result = await firebaseStore.isInCart(widget.item.id);
    if (!mounted) return;
    setState(() {
      isInCart = result;
    });
  }

  Future<void> toggleCart() async {
    if (isInCart) {
      // Corrected: use the id and match your FirebaseCart/DBHelper methods
      await firebaseStore.removePizza(widget.item.id);
      await DBHelper.removeFromCart(widget.item.id);
    } else {
      // Corrected: add the item to both storage systems
      await firebaseStore.addToCart(widget.item, 1);
      await DBHelper.addToCart(widget.item, 1);
    }
    await checkCartStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Added this line for black background
      appBar: AppBar(
        backgroundColor: Colors.black, // Match the AppBar to the background
        title: const Text("Pizza Detail", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(
              isInCart ? Icons.shopping_cart : Icons.add_shopping_cart,
              color: isInCart ? Colors.orange : Colors.white,
            ),
            onPressed: toggleCart,
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.item.image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              widget.item.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white, // Ensure text is visible on black
              ),
            ),
            const SizedBox(height: 12),

            // Description
            Text(
              widget.item.description,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}