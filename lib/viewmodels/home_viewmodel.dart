import 'package:fakahani/models/models.dart';
import 'package:flutter/foundation.dart';

class HomeViewModel extends ChangeNotifier {
  final List<ProductModel> _basket = [];

  List<ProductModel> get basket => List.unmodifiable(_basket);

  bool isInBasket(ProductModel product) => _basket.contains(product);

  void toggleBasket(ProductModel product) {
    if (_basket.contains(product)) {
      _basket.remove(product);
    } else {
      _basket.add(product);
    }
    notifyListeners();
  }
}
