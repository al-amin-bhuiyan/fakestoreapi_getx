class Product {
  final int? id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  Product({
    this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });
  factory Product.formJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      image: json['image'],
    );
  }

  Map<String,dynamic> toJson(){
    return {
      'title':title,
      'description':description,
      'price' :price,
      'category':category,
      'image':image
    };
  }
}
