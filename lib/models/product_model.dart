class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? discount;
  final String image;
  final String category;
  final String brand;
  final String? gender;
  final int stock;
  final double rating;
  final int reviewCount;
  final int sellCount;
  final bool isFeatured;
  final List<String> sizes;
  final List<String> colors;

  const ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discount,
    required this.image,
    required this.category,
    required this.brand,
    this.gender,
    required this.stock,
    required this.rating,
    required this.reviewCount,
    required this.sellCount,
    required this.isFeatured,
    required this.sizes,
    required this.colors,
  });

  bool get hasDiscount => discount != null && discount! < price;

  double get finalPrice => hasDiscount ? discount! : price;
}