import 'package:flutter/material.dart';
import 'package:fp2/service/service.auth/auth_service.dart';
import 'package:fp2/service/service.storage/firebase_database_cart.dart';
import '../dp/DBHelper.dart';
import '../model/PizzaItem.dart';
import '../utiles/shared_pref.dart';
import '../navigation/AppRoutes.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PizzaHomeScreen extends StatefulWidget {
  const PizzaHomeScreen({super.key});

  @override
  State<PizzaHomeScreen> createState() => _PizzaHomeScreenState();
}

class _PizzaHomeScreenState extends State<PizzaHomeScreen> {
  final List<PizzaItem> menu = [
    PizzaItem(id: 1, title: "Pepperoni Pizza", price: 16.99, image: "assets/margherita.webp", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 2, title: "Margherita", price: 12.99, image: "assets/thimotius-timmy-qVOtaDNIOlI-unsplash.jpg", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 3, title: "Mediterranean-Veggie", price: 18.99, image: "assets/Mediterranean-Veggie.jpg", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 4, title: "Pepperoni Feast", price: 18.99, image: "assets/pepperoni_pizza.jpg", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 5, title: "Pesto Veggie", price: 18.99, image: "assets/pesto-veggie.png", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 6, title: "Spice Jalapeño", price: 18.99, image: "assets/spice-pepperoni & jalpino.png", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 7, title: "Spinach & Feta", price: 18.99, image: "assets/spinach&feta.webp", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 8, title: "Truffle Mushroom", price: 18.99, image: "assets/truffle_mushroom_pizza.jpg", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
    PizzaItem(id: 9, title: "Veggie Supreme", price: 18.99, image: "assets/veggie-supreme.png", description: "Preheat the oven to 240C/220 Fan/Gas For the pizza dough, place the flour, yeast and salt into a large mixing bowl and stir to combine. Make a well in the centre of the dry ingredients and pour in the warm water and oil. Mix the wet ingredients into the dry ingredients using first a wooden spoon, then your hands, until the mixture comes together as a soft ball of dough.Turn out the dough onto a lightly floured work surface and knead it thoroughly for 8-10 minutes, or until the dough has become smooth and springy to the touch and is no longer sticky. Use a floured finger to make an indent in the surface of the dough; it should spring back when the dough is ready.Dust the work surface again with a little more flour, then roll out the pizza dough, moving it around on the work surface as you roll to keep the shape circular and prevent the dough from sticking, until you have a large, thin disc. Press your fingertips down into the dough all over the pizza base. This prevents it from rising too much during cooking.For the topping, spread the passata over the pizza base, leaving a 2cm/1in gap around the edge. Season, to taste, with salt and freshly ground black pepper. Scatter over the roasted pepper slices, pepperoni slices and pieces of mozzarellaBake the pizza in the oven for 10-15 mins, or until the base is crisp and starting to char around the edges. Before serving, drizzle over a little olive oil, garnish with the basil sprigs, and season again with a grinding of black pepper."),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Golden Gourmet",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.orange),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.cart).then((_) => setState(() {})),
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: const Color(0xFF1E1E1E),
                  title: const Text("Logout", style: TextStyle(color: Colors.white)),
                  content: const Text("Are you sure you want to sign out?",
                      style: TextStyle(color: Colors.white70)),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel", style: TextStyle(color: Colors.orange)),
                    ),
                    TextButton(
                      onPressed: () async {
                        Navigator.pop(context);

                        // Clear Firebase session
                        await FirebaseAuth.instance.signOut();

                        // Clear the SharedPref flag
                        await AuthPrefs.logout();

                        if (mounted) {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.signup,
                                (route) => false,
                          );
                        }
                      },
                      child: const Text("Logout", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 220,
              width: double.infinity,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/thimotius-timmy-qVOtaDNIOlI-unsplash.jpg"),
                      fit: BoxFit.cover)),
              child: Container(
                  color: Colors.black54,
                  alignment: Alignment.center,
                  child: const Text("PIZZA IS ALWAYS THE ANSWER",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2))),
            ),
            const Padding(
                padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
                child: Text("Our Menu",
                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold))),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.62,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: menu.length,
              itemBuilder: (context, index) => PizzaCard(item: menu[index]),
            ),
          ],
        ),
      ),
    );
  }
}

class PizzaCard extends StatefulWidget {
  final PizzaItem item;
  const PizzaCard({super.key, required this.item});

  @override
  State<PizzaCard> createState() => _PizzaCardState();
}

class _PizzaCardState extends State<PizzaCard> {
  int quantity = 1;

  @override
  void initState() {
    super.initState();
    _loadQuantity();
  }

  Future<void> _loadQuantity() async {
    final items = await DBHelper.getRawCartItems();
    final match = items.firstWhere(
          (m) => m['id'] == widget.item.id,
      orElse: () => {},
    );
    if (match.isNotEmpty && mounted) {
      setState(() {
        quantity = match['quantity'] ?? 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.details, arguments: widget.item)
          .then((_) => setState(() {})),
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: const Color(0xFF1E1E1E),
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: Image.asset(widget.item.image, fit: BoxFit.cover),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: FutureBuilder<bool>(
                  // Check the local database to see if this specific pizza is in the cart
                  // future: FirebaseCart.instance.isInCart(widget.item.id),
                  future: DBHelper.isInCart(widget.item.id),
                  builder: (context, snapshot) {
                    final bool inCart = snapshot.data ?? false;

                    return Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        Text(
                          "\$${(widget.item.price * quantity).toStringAsFixed(2)}",
                          style: const TextStyle(
                              color: Colors.orange, fontSize: 16, fontWeight: FontWeight.bold),
                        ),

                        // Quantity Row
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.all(4),
                                icon: const Icon(Icons.remove_circle, color: Colors.orange, size: 24),
                                onPressed: () {
                                  if (quantity > 1) setState(() => quantity--);
                                },
                              ),
                              Text("$quantity",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.all(4),
                                icon: const Icon(Icons.add_circle, color: Colors.orange, size: 24),
                                onPressed: () => setState(() => quantity++),
                              ),
                            ],
                          ),
                        ),

                        // Add / Remove Button
                        SizedBox(
                          width: double.infinity,
                          height: 38,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: inCart ? const Color(0xFFB71C1C) : Colors.orange,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              padding: EdgeInsets.zero,
                            ),
                            onPressed: () async {
                              try {

                                if (inCart) {
                                  await FirebaseCart.instance.removePizza(widget.item.id);
                                  await DBHelper.removeFromCart(widget.item.id);
                                } else {
                                  await FirebaseCart.instance.addToCart(widget.item, quantity);
                                  await DBHelper.addToCart(widget.item, quantity);
                                }

                                print("SUCCESS");

                                setState(() {});

                              } catch (e) {
                                print("ERROR: $e");
                              }
                            },
                            child: Text(
                              inCart ? "Remove" : "Add to Cart",
                              style: const TextStyle(
                                  color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold),
                            ),
                          ),
                        )
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}