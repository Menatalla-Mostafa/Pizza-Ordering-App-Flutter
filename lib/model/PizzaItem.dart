class PizzaItem {
  final int id;
  final String title;
  final String image;
  final String description;
  final double price;


  PizzaItem({
    required this.id,
    required this.title,
    required this.image,
    required this.description,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'image': image,
      'description': description,
      'price': price,
    };
  }

  factory PizzaItem.fromMap(Map<String, dynamic> map) {
    return PizzaItem(
      id: map['id'],
      title: map['title'],
      image: map['image'],
      description: map['description'],
      price: (map['price'] as num).toDouble(),
    );
  }
}