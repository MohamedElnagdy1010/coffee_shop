import 'package:flutter/material.dart';

class Drinks extends StatelessWidget {
  const Drinks({
    super.key,
    required this.image,
    required this.name,
    required this.title,
  });
  final String image;
  final String name;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Card(
            elevation: 9,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                15,
              ), // استخدم BorderRadius هنا
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  colors: [Colors.brown.shade200, Colors.brown.shade800],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 70,
                  horizontal: 10,
                ),
                child: Row(),
              ),
            ),
          ),

          //  Card(
          //   elevation: 9,
          //   shape: RoundedRectangleBorder(
          //     borderRadius: BorderRadiusGeometry.circular(15),
          //   ),
          //   color: const Color.fromARGB(255, 122, 97, 97),
          //   child: Padding(
          //     padding: EdgeInsetsGeometry.symmetric(
          //       vertical: 70,
          //       horizontal: 10,
          //     ),
          //     child: Row(),
          //   ),
          // ),
        ),
        Positioned(
          top: -10,
          bottom: 50,
          left: 20,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Image.asset(image, fit: BoxFit.contain),
              Container(
                width: 70,
                height: 20,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade900,
                      blurRadius: 40,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 30,
          right: 90,
          bottom: 0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              Text(title, style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        Positioned(
          top: 70,
          right: 60,
          bottom: 0,
          child: Container(
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white30),
            ),
            child: Icon(
              Icons.arrow_forward,
              size: 20,
              color: const Color.fromARGB(255, 212, 198, 198),
            ),
          ),
        ),
      ],
    );
  }
}
