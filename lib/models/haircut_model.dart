class HaircutModel {
  final int id;
  final String modelName;
  final String imageUrl;
  final String description;
  final int price;
  final double rating;

  HaircutModel({
    required this.id,
    required this.modelName,
    required this.imageUrl,
    required this.description,
    required this.price,
    required this.rating,
  });

  factory HaircutModel.fromJson(Map<String, dynamic> json) {
    return HaircutModel(
      id: json['id'] ?? 0,
      modelName: json['modelName'],
      imageUrl: json['imageUrl'],
      description: json['description'],
      price: json['price'],
      rating: json['rating'].toDouble(),
    );
  }
}
