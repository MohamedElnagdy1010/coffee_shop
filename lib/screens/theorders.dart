import 'package:coffee_shop/provider/cart.dart';
import 'package:coffee_shop/shared/appbarwidget.dart';
import 'package:coffee_shop/shared/costomdrawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TheOrders extends StatefulWidget {
  const TheOrders({super.key});

  @override
  State<TheOrders> createState() => _TheOrdersState();
}

class _TheOrdersState extends State<TheOrders> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Costomdrawer(),
      appBar: const Appbarwidget(title: "My Orders"),

      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [Colors.brown.shade200, Colors.brown.shade800],
            center: Alignment.center,
            radius: 0.8,
          ),
        ),
        child: Consumer<Cart>(
          builder: (context, cart, child) {
            // ✅ لو السلة فاضية
            if (cart.mycart.isEmpty) {
              return const Center(
                child: Text(
                  "Your cart is empty ☕",
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }

            // ✅ لو فيها منتجات
            return ListView.builder(
              itemCount: cart.mycart.length,
              itemBuilder: (context, index) {
                final product = cart.mycart[index];
                return Card(
                  color: Colors.brown.shade100,
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(product.image),
                      radius: 25,
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "\$${product.price.toStringAsFixed(2)}",
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_rounded, color: Color.fromARGB(211, 105, 5, 5)),
                      onPressed: () {
                        cart.removeProduct(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${product.name} removed from cart."),
                            backgroundColor: Colors.brown.shade700,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),

      // ✅ عرض الإجمالي أسفل الصفحة
      bottomNavigationBar: Consumer<Cart>(
        builder: (context, cart, child) => Container(
          padding: const EdgeInsets.all(20),
          color: Colors.brown.shade800,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total: \$${cart.totalPrice.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton(
                onPressed: cart.mycart.isEmpty ? null : () {
                  cart.clearCart();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Order placed successfully! ☕"),
                      duration: Duration(seconds: 4),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown.shade400,
                  foregroundColor: Colors.black,
                ),
                child: const Text(
                  "Checkout",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
