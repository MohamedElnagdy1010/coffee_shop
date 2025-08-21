import 'package:flutter/material.dart';

class Stateofcoffee extends StatefulWidget {
  const Stateofcoffee({super.key});

  @override
  State<Stateofcoffee> createState() => _StateofcoffeeState();
}

class _StateofcoffeeState extends State<Stateofcoffee> {
  bool isIced = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.brown.shade500,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCoffeeToggle("Iced", isIced),
          _buildCoffeeToggle("Hot", !isIced),
        ],
      ),
    );
  }

  Widget _buildCoffeeToggle(label, bool isslected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isIced = label == "Iced"; // كل ضغطة تغير الحالة
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        padding: EdgeInsets.symmetric(horizontal: 10),
        curve: Curves.easeInToLinear,
        // width: 70,
        // height: 50,
        // alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isslected ? Colors.brown.shade200 : Colors.brown.shade500,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(label, style: const TextStyle(fontSize: 16)),
        ),
      ),
    );
  }
}
