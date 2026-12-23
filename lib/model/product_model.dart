class ProductModel {
  String id;
  String name;
  double price;
  String description;
  String? image;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'price': this.price,
      'image': this.image,
      'description': this.description,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      name: map['name'] as String,
      image: map['image'] as String?,
      price: map['price'] as double,
      description: map['description'] as String,
    );
  }
}