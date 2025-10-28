// ignore_for_file: file_names

import 'package:coffee_shop/components/drinks.dart';

import 'package:coffee_shop/modle.dart';
import 'package:coffee_shop/screens/drinks_details.dart';
import 'package:coffee_shop/shared/appbarwidget.dart';
import 'package:coffee_shop/shared/costomdrawer.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  ScrollController controller = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: const Color.fromARGB(255, 112, 59, 59),
      drawer:
      
      Costomdrawer(),
      appBar: Appbarwidget(title: "Home page",),
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [Colors.brown.shade200, Colors.brown.shade800],
            center: Alignment.center,
            radius: 0.8,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            children: [
              SizedBox(height: 50),

              Expanded(
                child: ListView.builder(

                  controller: controller,
                  itemCount: DrinkModle.drinks.length,
                  itemBuilder: (context, index) {
                    final drink = DrinkModle.drinks[index];
                    return AnimatedBuilder(
                      animation: controller,
                      builder: (context, child) {
                        double offset = 0;
                        if (controller.hasClients) {
                          offset = controller.offset / 100 - index;
                        }
                        offset = offset.clamp(0, 2);
                        return Transform.scale(
                          scale: 1 - (offset * 0.2),
                          child: GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) => DrinksDetails(drink: drink),
                              ),
                            ),

                            child: Drinks(
                              image: drink.image,
                              name: drink.name,
                              title: drink.shortTitle,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
