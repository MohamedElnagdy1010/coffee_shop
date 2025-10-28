// ignore_for_file: deprecated_member_use

import 'package:coffee_shop/screens/HomeView.dart';
import 'package:coffee_shop/reg&login/regester.dart';
import 'package:coffee_shop/shared/textfield.dart';
import 'package:flutter/material.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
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
              top: 100,
              right: 100,
              left: 100,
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
                  "Log in",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 100,
              right: 30,
              left: 30,
              child: Expanded(
                child: Container(
                  height: 450,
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
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        TextField(
                          keyboardType: TextInputType.emailAddress,
                          obscureText: false,
                          decoration: textField.copyWith(
                            hintText: "Enter Your Emil : ",
                          ),
                        ),
                        SizedBox(height: 50),
                        TextField(
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: true,
                          decoration: textField.copyWith(
                            hintText: "Enter Your password : ",
                          ),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {
                              Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => HomeView(),
                        ),
                      );
                          },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                              Colors.orange,
                            ),
                            padding: MaterialStateProperty.all(
                              EdgeInsets.symmetric(horizontal: 110,vertical: 10),
                            ),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          child: Text(
                            "Sign In",
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                          
                            child: Text(
                              'Forget my password ?',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(height: 50,),
                          ElevatedButton(
                          onPressed: () {      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => Regester(),
                        ),
                      );
                      
                      },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                              Colors.white54,
                            ),
                            padding: MaterialStateProperty.all(
                              EdgeInsets.symmetric(horizontal: 100,vertical: 10),
                            ),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          child: Text(
                            "Regester",
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
