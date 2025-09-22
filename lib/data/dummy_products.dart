class Product {
  final String id;
  final String restaurantId;
  final String name;
  final String imageUrl;
  final double price;
  final String description;

  Product({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
  });
}

final List<Product> dummyProducts = [

  Product(
    id: 'p1',
    restaurantId: 'r1',
    name: 'Pizza Margherita',
    imageUrl: 'https://media.istockphoto.com/id/686957124/pt/foto/pizza-margherita.jpg?s=612x612&w=0&k=20&c=z30tlfLNJ4Y1gWKE2SfT98qFD6A4pe-WGF_SdNuNRzY=',
    price: 39.90,
    description: 'Clássica pizza italiana com molho de tomate e manjericão.',
  ),
  Product(
    id: 'p2',
    restaurantId: 'r1',
    name: 'Pizza Quatro Queijos',
    imageUrl: 'https://images.unsplash.com/photo-1594007654729-407eedc4be65',
    price: 45.90,
    description: 'Mistura deliciosa de queijos selecionados.',
  ),

  Product(
    id: 'p3',
    restaurantId: 'r2',
    name: 'Combo Sushi 20 peças',
    imageUrl: 'https://segredosdomundo.r7.com/wp-content/uploads/2021/09/tipos-de-sushi-conheca-a-variedade-de-sabores-dessa-comida-japonesa.jpg',
    price: 59.90,
    description: 'Variedade de sushi e sashimi para duas pessoas.',
  ),
  Product(
    id: 'p4',
    restaurantId: 'r2',
    name: 'Temaki Salmão',
    imageUrl: 'https://storage.deliveryvip.com.br/6otNJSb4-yFkSIklqUR-KziPdRG3D1YP_0ou5xRIpXM/s:400:0/Z3M6Ly9kZWxpdmVy/eXZpcC9raHB3d2di/dWI5aG9vbWwxenBw/M2RkNjY4MXJq',
    price: 25.00,
    description: 'Cone de alga com arroz e salmão fresco.',
  ),

  Product(
    id: 'p5',
    restaurantId: 'r3',
    name: 'Cheeseburger Clássico',
    imageUrl: 'https://images.unsplash.com/photo-1550547660-d9450f859349',
    price: 29.90,
    description: 'Hambúrguer artesanal com queijo e molho especial.',
  ),
  Product(
    id: 'p6',
    restaurantId: 'r3',
    name: 'Batata Frita',
    imageUrl: 'https://www.shutterstock.com/image-photo/french-fries-fresh-batata-frita-600nw-2645270247.jpg',
    price: 15.00,
    description: 'Porção de batatas fritas crocantes.',
  ),

  Product(
    id: 'p7',
    restaurantId: 'r4',
    name: 'Salada Mediterrânea',
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRseJeoU7bzDWrHCRUM7DP3F_qucfk6BinSQQ&s',
    price: 27.90,
    description: 'Salada fresca com legumes, azeite e temperos mediterrâneos.',
  ),
  Product(
    id: 'p8',
    restaurantId: 'r4',
    name: 'Hambúrguer Vegano',
    imageUrl: 'https://cdn.2rscms.com.br/imgcache/5054/uploads/5054/receitas/hamburgues-molho-marinada.jpg.webp',
    price: 32.90,
    description: 'Hambúrguer de grão-de-bico com molho especial.',
  ),
];
