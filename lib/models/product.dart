class Product {
  final String name;
  final double price;
  final String image;

  Product({required this.name, required this.price, required this.image});
}

final products = List.generate(
  40,
  (i) => Product(
    name: 'Burger ${i + 1}',
    price: 200 + i * 25,
    image: 'https://picsum.photos/300/300?random=$i',
  ),
);
