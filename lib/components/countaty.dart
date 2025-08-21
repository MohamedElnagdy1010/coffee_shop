import 'package:flutter/material.dart';

class Countaty extends StatefulWidget {
  const Countaty({super.key});

  @override
  State<Countaty> createState() => _CountatyState();
}

class _CountatyState extends State<Countaty> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.brown.shade500,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                counter++;
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                width: 30,
                height: 25,
                child: Text(
                  "+",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700,color: const Color.fromARGB(255, 231, 226, 226)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
              width: 30,
              height: 25,
              child: Text(
                "$counter",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700,color: const Color.fromARGB(255, 231, 226, 226)),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                counter == 0 ? counter : counter--;
              });
            },
            child: Container(
              width: 50,
              height: 25,
              child: Text(
                "-",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700,color: const Color.fromARGB(255, 231, 226, 226)),
              ),
            ),
          ),

          //
        ],
      ),
    );
  }
}
