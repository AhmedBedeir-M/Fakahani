import 'package:fakahani/models/models.dart';

class AppData {
  AppData._();

  static const List<String> banners = [
    'assets/images/banners/Slider 1.png',
    'assets/images/banners/Slider 2.png',
    'assets/images/banners/Slider 3.png',
  ];

  static final List<ProductModel> products = const [
    ProductModel(image: 'assets/images/fruits/banana.png', name: 'Banana', price: 3.99, rate: 4, rateCount: 287),
    ProductModel(image: 'assets/images/fruits/lemon.png', name: 'Lemon', price: 3.96, rate: 4.7, rateCount: 860),
    ProductModel(image: 'assets/images/fruits/orange.png', name: 'Orange', price: 1.74, rate: 5, rateCount: 369),
    ProductModel(image: 'assets/images/fruits/pepper.png', name: 'Pepper', price: 67.99, rate: 1.5, rateCount: 97),
    ProductModel(image: 'assets/images/fruits/purex.png', name: 'Purex', price: 16, rate: 3, rateCount: 24),
  ];

  static final List<CategoryModel> categories = const [
    CategoryModel(image: 'assets/images/category/Fruits.png', name: 'Fruits'),
    CategoryModel(image: 'assets/images/category/Beverages.png', name: 'Beverages'),
    CategoryModel(image: 'assets/images/category/Laundry.png', name: 'Laundry'),
    CategoryModel(image: 'assets/images/category/Milk & egg.png', name: 'Milk & egg'),
    CategoryModel(image: 'assets/images/category/Vegetables.png', name: 'Vegetables'),
  ];
}
