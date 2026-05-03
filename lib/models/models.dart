class ProductModel {
  const ProductModel({
    required this.image,
    required this.name,
    required this.price,
    required this.rate,
    required this.rateCount,
  });

  final String image;
  final String name;
  final double price;
  final double rate;
  final int rateCount;
}

class CategoryModel {
  const CategoryModel({required this.image, required this.name});

  final String image;
  final String name;
}
