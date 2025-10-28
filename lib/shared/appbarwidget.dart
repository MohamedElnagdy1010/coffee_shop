// ignore_for_file: empty_constructor_bodies, override_on_non_overriding_member

import 'package:coffee_shop/provider/cart.dart';
import 'package:coffee_shop/screens/theorders.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Appbarwidget extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  const Appbarwidget({super.key, required this.title});

  @override
  State<Appbarwidget> createState() => _AppbarwidgetState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); 
}

class _AppbarwidgetState extends State<Appbarwidget> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.brown.shade800,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(
            Icons.menu,
            color: Colors.white70, // اللون
            size: 30, // الحجم
          ),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),

      title: Text(
        widget.title,
        style: TextStyle(
          color: const Color.fromARGB(186, 255, 255, 255),
          fontSize: 25,
          fontWeight: FontWeight.w700,
        ),
      ),

      actions: [
        Stack(
          children: [
            Positioned(
              bottom: 30,
              left: 5,
              child: Consumer<Cart>(
                builder: ((context, classInstancee, child) {
                  return Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 231, 226, 211),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "  ${classInstancee.mycart.length}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: const Color.fromARGB(164, 0, 0, 0),
                      ),
                    ),
                  );
                }),
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => TheOrders()),
                );
              },
              icon: Icon(Icons.add_shopping_cart, color: Colors.white54),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: 
           Consumer<Cart>(
  builder: ((context, classInstancee, child) {
  return   Text(
            "  \$ ${classInstancee.price}",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white54,
            ),
          );
})),
        



        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
