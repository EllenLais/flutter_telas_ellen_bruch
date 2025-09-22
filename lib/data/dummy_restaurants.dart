class Restaurant {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final String description;

  Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.description,
  });
}

final List<Restaurant> dummyRestaurants = [
  Restaurant(
    id: 'r1',
    name: 'Pizzaria Napoli',
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8fzQvSjFep3HAM7I33WcDyx2-92XhBkr7NQ&s',
    rating: 4.8,
    description: 'As melhores pizzas artesanais da cidade!',
  ),
  Restaurant(
    id: 'r2',
    name: 'Sushi House',
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSPCyZ8hrY0VbNXoboQwNOQpkB41aosTbP3kQ&s',
    rating: 4.6,
    description: 'Sushi fresco e sashimis incríveis.',
  ),
  Restaurant(
    id: 'r3',
    name: 'Burger Station',
    imageUrl: 'https://storage.googleapis.com/prod-cardapio-web/uploads/company/logo/10044/a24eb7acLOGO_BURGER.jpg',
    rating: 4.7,
    description: 'Hambúrgueres artesanais e batatas crocantes.',
  ),
  Restaurant(
    id: 'r4',
    name: 'Veggie Delight',
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLgkmYvmvNnMdwji6OaUYbYqRSI5uYkiOb_X0BsuBXunblfW1ciEcnrsdHm8Gj6XirNdQ&usqp=CAU',
    rating: 4.5,
    description: 'Opções vegetarianas e veganas deliciosas.',
  ),
];
