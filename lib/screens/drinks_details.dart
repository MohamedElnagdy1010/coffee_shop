import 'package:coffee_shop/provider/cart.dart';
import 'package:coffee_shop/shared/appbarwidget.dart';
import 'package:coffee_shop/shared/costomdrawer.dart';
import 'package:flutter/material.dart';
import 'package:coffee_shop/modle.dart';
import 'package:provider/provider.dart';

class DrinksDetails extends StatefulWidget {
  final DrinkModle drink;
  const DrinksDetails({super.key, required this.drink});

  @override
  State<DrinksDetails> createState() => _DrinksDetailsState();
}

class _DrinksDetailsState extends State<DrinksDetails> {
  int isSelected = 1; // Medium by default
  bool showMore = false;

  final sizes = ["Small", "Medium", "Large"];
  final sizeMultipliers = [0.8, 1.0, 1.2];

  @override
  Widget build(BuildContext context) {
    final basePrice = widget.drink.price;
    final selectedPrice = basePrice * sizeMultipliers[isSelected];

    return Scaffold(
      drawer: Costomdrawer(),
      appBar: Appbarwidget(title: widget.drink.name),

      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [Colors.brown.shade200, Colors.brown.shade800],
            center: Alignment.center,
            radius: 0.8,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // صورة المشروب
              SizedBox(
                height: 500,

                child: Hero(
                  tag: widget.drink.image,
                  child: Image.asset(widget.drink.image, scale: 3),
                ),
              ),
              const SizedBox(height: 20),

              // السعر
              Text(
                "\$ ${selectedPrice.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              // الوصف القصير
              Text(
                widget.drink.shortTitle,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 16),

              // الفقرة (الوصف الطويل)
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 300),
                firstChild: Text(
                  widget.drink.description.length > 120
                      ? "${widget.drink.description.substring(0, 120)}..."
                      : widget.drink.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
                secondChild: Text(
                  widget.drink.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
                crossFadeState: showMore
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  setState(() {
                    showMore = !showMore;
                  });
                },
                child: Text(
                  showMore ? "Show Less" : "Show More",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 255, 213, 161),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // اختيار الحجم
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(sizes.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() => isSelected = index);
                    },
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: isSelected == index
                          ? const Color.fromARGB(255, 231, 187, 53)
                          : Colors.brown.shade300,
                      child: Text(
                        sizes[index],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected == index
                              ? Colors.black
                              : Colors.white70,
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 30),

              // زر الإضافة للسلة
              Consumer<Cart>(
                builder: ((context, classInstancee, child) {
                  return ElevatedButton.icon(
                    onPressed: () {
                      classInstancee.addProduct(widget.drink);

                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(
                      //     content: Text(
                      //       "${widget.drink.name} added to cart successfully!",
                      //       style: const TextStyle(color: Colors.white),
                      //     ),
                      //     backgroundColor: Colors.brown.shade700,
                      //     duration: const Duration(seconds: 2),
                      //   ),
                      // );
                      //  print(classInstancee.mycart.length);
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 231, 187, 53),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
