import 'package:carousel_slider/carousel_slider.dart';
import 'package:fakahani/data/app_data.dart';
import 'package:fakahani/resoursces/app_color.dart';
import 'package:fakahani/test.dart' show Test;
import 'package:fakahani/viewmodels/home_viewmodel.dart';
import 'package:fakahani/widgets/basket_bar.dart';
import 'package:fakahani/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = HomeViewModel();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _vm,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                SvgPicture.asset('assets/images/icons/motor.svg'),
                const SizedBox(width: 10),
                const Text('61 Hopper street..'),
                const SizedBox(width: 6),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 34),
                const Spacer(),
                SvgPicture.asset('assets/images/icons/basket.svg'),
              ],
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CarouselSlider.builder(
                        itemCount: AppData.banners.length,
                        itemBuilder: (_, index, __) =>
                            Image.asset(AppData.banners[index]),
                        options: CarouselOptions(
                          height: 302,
                          viewportFraction: 0.8,
                          autoPlay: true,
                          autoPlayInterval: const Duration(seconds: 4),
                          autoPlayAnimationDuration:
                              const Duration(milliseconds: 800),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enlargeCenterPage: true,
                          enlargeFactor: 0.3,
                        ),
                      ),
                      CarouselSlider.builder(
                        itemCount: AppData.categories.length,
                        itemBuilder: (_, index, __) {
                          final cat = AppData.categories[index];
                          return Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: Container(
                                  width: 100,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    color: AppColor.categoryBar,
                                    borderRadius: BorderRadius.circular(60),
                                  ),
                                  child: Image.asset(cat.image),
                                ),
                              ),
                              Text(cat.name),
                            ],
                          );
                        },
                        options: CarouselOptions(
                          height: 140,
                          viewportFraction: 0.24,
                          enableInfiniteScroll: true,
                          enlargeCenterPage: false,
                          enlargeFactor: 0.3,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 40),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Fruits',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 20),
                            ),
                            InkWell(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const Test()),
                              ),
                              child: Text(
                                'See all',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppColor.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: AppData.products.map((item) {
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
                            }).toList(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
              BasketBar(basket: _vm.basket),
            ],
          ),
        );
      },
    );
  }
}
