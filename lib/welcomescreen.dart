// ignore_for_file: deprecated_member_use

import 'package:coffee_shop/reg&login/regester.dart';
import 'package:coffee_shop/reg&login/signin.dart';
import 'package:flutter/material.dart';

class Welcomescreen extends StatefulWidget {
  const Welcomescreen({super.key});

  @override
  State<Welcomescreen> createState() => _WelcomescreenState();
}

class _WelcomescreenState extends State<Welcomescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF5E6D3),
              Color(0xFFD7B89C),
              Color(0xFFB08968),
              Color(0xFF7F5539),
              Color(0xFF3E2C24),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset("assets/wellcome.png", fit: BoxFit.cover),
            ),
            Positioned(
              top: 150,
              right: 40,
              left: 40,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(162, 127, 85, 57),
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Text(
                  "Coffee is the best way to say good morning.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color.fromARGB(230, 236, 198, 181),
                    fontSize: 35,

                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                    wordSpacing: 3,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(2, 8),
                        blurRadius: 3,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 270,
              right: 100,
              left: 100,
              child: Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4D332D),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFB35C38).withOpacity(0.6),
                        blurRadius: 40,
                        spreadRadius: 20,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset(
                      "assets/coffee-cup-3 1.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 150,
              right: 40,
              left: 40,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFF7F5539).withOpacity(0.8),
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Text(
                  "Welcome to Mido’s Coffee",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // أزرار الدخول والتسجيل
            Positioned(
              bottom: 50,
              right: 40,
              left: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => SigninScreen(),
                        ),
                      );
                    },
                    child: buildButton("Login"),
                  ),
                  GestureDetector(onTap: () {        Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => Regester(),
                        ),
                      );}, child: buildButton("Register")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildButton(String text) {
    return Container(
      width: 120,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFF6F4E37), // لون بني زرار
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 10,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
