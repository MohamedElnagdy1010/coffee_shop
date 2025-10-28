
// ignore_for_file: use_super_parameters, unused_import

import 'package:coffee_shop/screens/HomeView.dart';
import 'package:coffee_shop/provider/cart.dart';
import 'package:coffee_shop/screens/drinks_details.dart';
import 'package:provider/provider.dart';
import 'package:coffee_shop/welcomescreen.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
 
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {return Cart();},
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(useMaterial3: true),
        home: Welcomescreen(),
      ),
    );
  }
}