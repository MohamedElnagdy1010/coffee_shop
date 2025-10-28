import 'package:flutter/material.dart';

class Costomdrawer extends StatelessWidget {
  const Costomdrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 30,
      shadowColor: const Color.fromARGB(255, 226, 95, 7),

      child: Container(
        color: const Color.fromARGB(197, 173, 66, 27),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/top-view-coffee-accessories-table.jpg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  accountName: Text(
                    "Mohamed Elnagdy",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                  accountEmail: Text(
                    "Mido@gmail.com",
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  currentAccountPictureSize: Size.square(99),
                  currentAccountPicture: CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage(
                      "assets/WhatsApp Image 2024-06-04 at 19.22.01_3aeb9adf.jpg",
                    ),
                  ),
                ),

                ListTile(
                  title: Text(
                    "Home",
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  leading: Icon(Icons.home),
                  iconColor: Colors.white,
                  onTap: () {},
                ),

                ListTile(
                  title: Text(
                    "My products",
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  leading: Icon(Icons.add_shopping_cart),
                  iconColor: Colors.white,
                  onTap: () {},
                ),

                ListTile(
                  title: Text(
                    "About",
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  leading: Icon(Icons.help_center),
                  iconColor: Colors.white,
                  onTap: () {},
                ),

                ListTile(
                  title: Text(
                    "Logout",
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  leading: Icon(Icons.exit_to_app),
                  iconColor: Colors.white,
                  onTap: () {},
                ),
              ],
            ),

            Container(
              //  width: 200,
              decoration: BoxDecoration(
                color: Colors.brown.shade200,
                borderRadius: BorderRadius.circular(100),
              ),
              margin: EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Call Us ==>>",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 138, 48, 48),
                      ),
                    ),

                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.call),
                      iconSize: 25,
                      color: Color.fromARGB(255, 138, 48, 48),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
