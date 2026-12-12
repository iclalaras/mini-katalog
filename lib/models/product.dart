class Product {
  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    required this.specs,
  });

  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String currency;
  final String image;
  final Map<String, String> specs;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      tagline: json['tagline'],
      description: json['description'],
      price: json['price'],
      currency: json['currency'],
      image: json['image'],
      specs: Map<String, String>.from(json['specs']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'currency': currency,
      'image': image,
      'specs': specs,
    };
  }

  String get imageAsset {
    final filename = image.split('/').last.replaceAll('.png', '.jpg');
    return 'assets/images/$filename';
  }

  // Eğitim verisinde kategori alanı yok. Ürün ailesini adından buluyoruz.
  String get category {
    if (name.startsWith('iPhone')) return 'Telefon';
    if (name.startsWith('Mac') || name.startsWith('iMac')) return 'Bilgisayar';
    if (name.startsWith('iPad')) return 'Tablet';
    if (name.startsWith('Apple Watch') || name.startsWith('Apple Vision'))
      return 'Giyilebilir';
    if (name.startsWith('AirPods') || name.startsWith('HomePod')) return 'Ses';
    return 'Diğer';
  }
}
