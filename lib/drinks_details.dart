// ignore_for_file: sized_box_for_whitespace, deprecated_member_use

import 'package:coffee_shop/components/countaty.dart';
import 'package:coffee_shop/components/state.dart';
import 'package:coffee_shop/modle.dart';
import 'package:flutter/material.dart';

class DrinksDetails extends StatefulWidget {
  const DrinksDetails({super.key});

  @override
  State<DrinksDetails> createState() => _DrinksDetailsState();
}

class _DrinksDetailsState extends State<DrinksDetails> {
  final PageController _controller = PageController(viewportFraction: 0.5);
  double currnetpage = 0;
  int isslected = 0;

  final drinks = DrinkModle.drinks;

  /// الأحجام مع السعر
  final sizes = ["Small", "Medium", "Large"];
  final sizeMultipliers = [0.8, 1.0, 1.2]; // Small أقل 20% - Large أغلى 20%

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        currnetpage = _controller.page ?? 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final drink = drinks[currnetpage.round()];
    final basePrice = drink.price;
    final selectedPrice = (basePrice * sizeMultipliers[isslected])
        .toStringAsFixed(2);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [Colors.brown.shade200, Colors.brown.shade800],
            center: Alignment.center,
            radius: 0.8,
          ),
        ),
        child: Stack(
          children: [
            /// Header (اسم المشروب + السعر)
            Positioned(
              top: 80,
              left: 20,
              right: 20,
              child: _buildHeader(drink.name, drink.title, selectedPrice),
            ),

            /// PageView (عرض المشروبات)
            PageView.builder(
              controller: _controller,
              itemCount: drinks.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final scale = (1 - (currnetpage - index).abs() * 0.3).clamp(
                  0.6,
                  1.0,
                );
                final translateY = (currnetpage - index).abs() * 40;

                return Transform.translate(
                  offset: Offset(0, translateY),
                  child: Transform.scale(
                    scale: scale,
                    child: _buildDrinkImage(drinks[index].image),
                  ),
                );
              },
            ),

            /// Sizes (Small, Medium, Large)
            Positioned(
              bottom: 150,
              right: 0,
              left: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(sizes.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        isslected = index;
                      });
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: isslected == index
                              ? const Color.fromARGB(176, 231, 187, 53)
                              : Colors.brown.shade200,
                          child: Text(
                            sizes[index],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isslected == index
                                  ? Colors.black
                                  : const Color.fromARGB(255, 216, 215, 215),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),

            /// State + Countaty Buttons
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Expanded(child: Stateofcoffee()),
                    Expanded(child: Countaty()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Header widget
  Widget _buildHeader(String name, String title, String price) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// اسم المشروب + الوصف
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Text(
                name,
                key: ValueKey(name),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 15,
                color: Colors.white,
              ),
            ),
          ],
        ),

        /// السعر مع Animation
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          transitionBuilder: (child, animation) {
            return ScaleTransition(
              scale: animation,
              child: FadeTransition(opacity: animation, child: child),
            );
          },
          child: Text(
            "€ $price",
            key: ValueKey(price), // مهم عشان AnimatedSwitcher يشتغل
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  /// Drink image widget
  Widget _buildDrinkImage(String imagePath) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(imagePath, height: 600, fit: BoxFit.contain),
            Positioned(
              bottom: 100,
              child: Container(
                width: 120,
                height: 25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.6),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
