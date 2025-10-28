import 'package:coffee_shop/modle.dart';
import 'package:flutter/material.dart';

class Cart with ChangeNotifier {
  List<DrinkModle> mycart = [];
  double price = 0;


  addProduct(DrinkModle product) {
    mycart.add(product);
    price += product.price;
    notifyListeners();
  }

  removeProduct(DrinkModle product) {
    if (mycart.contains(product)) {
      mycart.remove(product);
      price -= product.price;
      if (price < 0) price = 0;
      notifyListeners();
    }
  }
   void clearCart() {
    mycart.clear();
    price = 0;
    notifyListeners();
  }

  // ✅ عدد المنتجات في السلة
  int get count => mycart.length;

  // ✅ المجموع الكلي
  double get totalPrice => price;
}
    