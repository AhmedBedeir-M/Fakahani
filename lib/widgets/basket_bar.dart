import 'package:fakahani/models/models.dart';
import 'package:fakahani/resoursces/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BasketBar extends StatelessWidget {
  const BasketBar({super.key, required this.basket});

  final List<ProductModel> basket;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: basket.isEmpty
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 12),
              child: Container(
                width: double.infinity,
                height: 77,
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 165,
                      child: ListView.builder(
                        itemCount: basket.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(left: 4.0),
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(basket[index].image),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const Spacer(),
                    Container(width: 2, height: 40, color: Colors.white),
                    const SizedBox(width: 10),
                    const Text(
                      'View Basket',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    SvgPicture.asset(
                      'assets/images/icons/basket.svg',
                      // ignore: deprecated_member_use
                      color: Colors.white,
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
    );
  }
}
