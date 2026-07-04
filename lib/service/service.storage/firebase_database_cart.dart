import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:fp2/model/PizzaItem.dart'; // Adjust if using PizzaItem or NewsModel

class FirebaseCart {
  FirebaseCart._();
  static final instance = FirebaseCart._();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  String? get _uid => _auth.currentUser?.uid;
   DatabaseReference get _cartRef => _db.ref("users/$_uid/cart");




  Future<void> addToCart(PizzaItem pizzas, int quantity) async {
    await _cartRef.child(pizzas.id.toString()).set({
      "title": pizzas.title,
      "image": pizzas.image,
      "description": pizzas.description,
      "price": pizzas.price,
      "id": pizzas.id,
      "quantity": quantity,
      "totalPrice": pizzas.price * quantity,
    });
  }
  Future<void> removePizza(int id) async {
    await _cartRef.child(id.toString()).remove();
  }

  Future<bool> isInCart(int id) async {
    final res = await _cartRef.child(id.toString()).get();
    return res.exists;
  }

  Future<List<PizzaItem>> getPizzas() async {

    final cart_Items = await _cartRef.get();

    if (!cart_Items.exists || cart_Items.value == null) return [];

    final data = Map<String, dynamic>.from(cart_Items.value as Map);

    return data.entries.map((e) {
      final value = Map<String, dynamic>.from(e.value);

      // Using your PizzaItem model instead of NewsModel
      return PizzaItem.fromMap(value);
    }).toList();
  }
}