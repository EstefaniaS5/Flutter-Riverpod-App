class Product {
  const Product({ required this.id, required this.title, required this.description, required this.price, required this.image });

  final String id;
  final String title;
  final String description;
  final int price;
  final String image;
}
const List<Product> allProducts = [
  Product(id: '1', title: 'Furia Nocturna', description: 'Peluche de tamaño grande', price: 20, image: 'assets/chimuelo.png'),

  Product(id: '2', title: 'Mortífero Nader', description: 'Peluche de tamaño mediano', price: 15, image: 'assets/mortifero.png'),

  Product(id: '3', title: 'Pesadilla Monstruosa', description: 'Peluche de tamaño pequeño', price: 10, image: 'assets/pesadilla.png'),
];
