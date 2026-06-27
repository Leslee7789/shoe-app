class ShopItems {
  final String name;
  final String image;
  final double price;

  ShopItems({
    required this.name,
    required this.image,
    required this.price,
  });
}

final List<ShopItems> shopItems = [
  ShopItems(
    name: 'Nike Air Max 270',
    image: 'assets/shoe1.jpg',
    price: 150.0,
  ),
  ShopItems(
    name: 'Adidas Ultraboost',
    image: 'assets/shoe2.jpg',
    price: 180.0,
  ),
  ShopItems(
    name: 'Puma RS-X3',
    image: 'assets/shoe3.jpg',
    price: 120.0,
  ),
  ShopItems(
    name: 'New Balance 990v5',
    image: 'assets/shoe4.jpg',
    price: 175.0,
  ),
];