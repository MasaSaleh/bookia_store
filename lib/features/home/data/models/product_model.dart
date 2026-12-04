class ProductModel {
  final String id;
  final String title;
  final String description;
  final String imageCover;
  final List<String> images;
  final num price;
  final num? priceAfterDiscount;
  final num ratingsAverage;
  final String categoryName;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageCover,
    required this.images,
    required this.price,
    this.priceAfterDiscount,
    required this.ratingsAverage,
    required this.categoryName,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final category = json['category'];
    return ProductModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      imageCover: json['imageCover']?.toString() ?? '',
      images: (json['images'] as List? ?? []).map((e) => e.toString()).toList(),
      price: json['price'] as num? ?? 0,
      priceAfterDiscount: json['priceAfterDiscount'] as num?,
      ratingsAverage: json['ratingsAverage'] as num? ?? 0,
      categoryName: category is Map ? category['name']?.toString() ?? '' : '',
    );
  }
}
