class DrinkModle {
  final String image;
  final String name;
  final String shortTitle;
  final double price;
  final String description;

  DrinkModle({
    required this.image, 
    required this.name,
    required this.shortTitle,
    required this.price,
    required this.description,
  });

  static List<DrinkModle> drinks = [
    DrinkModle(
      image: "assets/Banana.png",
      name: "Banana",
      shortTitle: "20 flavor of your drink",
      price: 50,
      description:
          "A creamy and refreshing banana-flavored drink that perfectly blends natural sweetness with smooth texture. Ideal for those who love tropical vibes and a burst of energy in every sip.",
    ),
    DrinkModle(
      image: "assets/Brownie Island.png",
      name: "Brownie",
      shortTitle: "Rich chocolate indulgence",
      price: 60,
      description:
          "Rich and indulgent chocolate brownie drink with a hint of cocoa and creamy milk. It’s like drinking your favorite dessert — thick, smooth, and incredibly satisfying.",
    ),
    DrinkModle(
      image: "assets/carmel.png",
      name: "Caramel",
      shortTitle: "Smooth & sweet caramel taste",
      price: 70,
      description:
          "A sweet and buttery caramel drink that melts in your mouth. The perfect balance between rich flavor and silky smoothness, made for true caramel lovers.",
    ),
    DrinkModle(
      image: "assets/Chocolate.png",
      name: "Chocolate",
      shortTitle: "Classic chocolate perfection",
      price: 90,
      description:
          "Classic chocolate drink made with premium cocoa for an intense yet balanced flavor. It’s smooth, rich, and the ultimate comfort beverage for every occasion.",
    ),
    DrinkModle(
      image: "assets/Strawberry.png",
      name: "Strawberry",
      shortTitle: "Fresh and fruity flavor",
      price: 80,
      description:
          "A refreshing strawberry blend that’s fruity, creamy, and full of flavor. Perfect for anyone who loves a mix of sweetness and freshness in every sip.",
    ),
    DrinkModle(
      image: "assets/Salted Caramel.png",
      name: "Salted Caramel",
      shortTitle: "Sweet meets salty perfection",
      price: 60,
      description:
          "A delicious twist on the classic caramel — sweet and salty at the same time. Smooth, bold, and perfectly balanced for a unique flavor experience.",
    ),
  ];
}
