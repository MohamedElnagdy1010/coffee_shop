import 'package:coffee_shop/provider/cart.dart';
import 'package:coffee_shop/screens/theorders.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddToCart extends StatefulWidget {
  const AddToCart({super.key});

  @override
  State<AddToCart> createState() => _AddToCartState();
}

class _AddToCartState extends State<AddToCart> {
  @override
  Widget build(BuildContext context) {
    return   Positioned(
              left: 70,
              right: 70,
              bottom: 0,
              child:
              
           Consumer<Cart>(
  builder: ((context, classInstancee, child) {
  return      ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 197, 167, 76),
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 6,
                    ),
                    onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => TheOrders(),
                        ),
                      );
                      
                    },
                    icon: const Icon(Icons.shopping_cart, color: Colors.black),
                    label: Text(
                      "Add to Cart (€ ${classInstancee.price})",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                  )
            ;
})),
            )
        ;
  }
}