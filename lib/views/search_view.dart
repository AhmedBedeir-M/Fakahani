import 'package:fakahani/resoursces/app_color.dart';
import 'package:fakahani/viewmodels/search_viewmodel.dart';
import 'package:fakahani/widgets/basket_bar.dart';
import 'package:fakahani/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  late final SearchViewModel _vm;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _vm = SearchViewModel();
    _controller.addListener(() => _vm.updateQuery(_controller.text));
  }

  @override
  void dispose() {
    _controller.dispose();
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _vm,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              'Search',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            centerTitle: true,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: SvgPicture.asset('assets/images/icons/basket.svg'),
              ),
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    prefixIcon:
                        Icon(Icons.search, color: Colors.grey.shade400),
                    suffixIcon: _vm.query.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close,
                                color: Colors.grey.shade400),
                            onPressed: () {
                              _controller.clear();
                              _vm.clearQuery();
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: const Color(0xFFF6F6F6),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: AppColor.primary, width: 1.5),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: _vm.query.isEmpty
                      ? _buildEmptyState()
                      : _vm.results.isEmpty
                          ? _buildNoResults()
                          : _buildGrid(),
                ),
              ),
              BasketBar(basket: _vm.basket),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      key: const ValueKey('results'),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 265,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: _vm.results.length,
      itemBuilder: (context, index) {
        final item = _vm.results[index];
        return ProductItem(
          image: item.image,
          name: item.name,
          price: item.price,
          rate: item.rate,
          rateCount: item.rateCount,
          icon: _vm.isInBasket(item)
              ? const Icon(Icons.close)
              : const Icon(Icons.add),
          onTap: () => _vm.toggleBasket(item),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      key: const ValueKey('empty'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'Search for products',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Type a product name to get started',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      key: const ValueKey('no-results'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'No results for "${_vm.query}"',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try a different search term',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}
