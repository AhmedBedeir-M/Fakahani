import 'package:fakahani/data/app_data.dart';
import 'package:fakahani/models/models.dart';
import 'package:flutter/foundation.dart';

class SearchViewModel extends ChangeNotifier {
  String _query = '';
  List<ProductModel> _results = [];
  final List<ProductModel> _basket = [];

  String get query => _query;
  List<ProductModel> get results => List.unmodifiable(_results);
  List<ProductModel> get basket => List.unmodifiable(_basket);

  bool isInBasket(ProductModel product) => _basket.contains(product);

  void updateQuery(String value) {
    _query = value.trim().toLowerCase();
    _results = _query.isEmpty
        ? []
        : AppData.products
            .where((p) => p.name.toLowerCase().contains(_query))
            .toList();
    notifyListeners();
  }

  void clearQuery() {
    _query = '';
    _results = [];
    notifyListeners();
  }

  void toggleBasket(ProductModel product) {
    if (_basket.contains(product)) {
      _basket.remove(product);
    } else {
      _basket.add(product);
    }
    notifyListeners();
  }
}
