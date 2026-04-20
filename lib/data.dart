import 'dart:ui';

import 'package:flutter/material.dart';

enum Category { STAIR, DOOR, WINDOW, CLOCK, WALL }
enum DesignType { FREE, PREMIUM, TRENDING }

Map<Category, String> categoryNames = {
  Category.STAIR: "Stairs",
  Category.DOOR: "Doors",
  Category.WINDOW: "Windows",
  Category.CLOCK: "Clocks",
  Category.WALL: "Wall Art",
};
Color getCategoryColor(Category category) {
  switch (category) {
    case Category.STAIR:
      return Colors.orange;
    case Category.DOOR:
      return Colors.blue;
    case Category.WINDOW:
      return Colors.green;
    case Category.CLOCK:
      return Colors.red;
    case Category.WALL:
      return Colors.purple;
  }
}

class Design {
  final String id; // ✅ ADD THIS
  String title;
  String location; // optional (or remove later)
  String size;     // replace distance
  DesignType type;
  Category category;
  String imageUrl;
  bool favorite;
  bool newest;

  Design(
      this.id, // ✅ REQUIRED
      this.title,
      this.location,
      this.size,
      this.type,
      this.category,
      this.imageUrl,
      this.favorite,
      this.newest,
      );
}
List<Design> getDesignList() {
  return [

// ================== STAIRS ==================
    Design("1","Modern Stair Railing", "Pakistan", "120cm", DesignType.FREE, Category.STAIR, "assets/images/cats/cat_1.jpg", true, true),
    Design("2","Spiral Stair Design", "Turkey", "180cm", DesignType.PREMIUM, Category.STAIR, "assets/images/cats/cat_1.jpg", false, true),
    Design("3","Laser Cut Stair Panel", "Dubai", "150cm", DesignType.TRENDING, Category.STAIR, "assets/images/cats/cat_2.jpg", true, false),
    Design("4","Glass CNC Stair Frame", "USA", "200cm", DesignType.PREMIUM, Category.STAIR, "assets/images/cats/cat_1.jpg", false, true),
    Design("5","Wooden Stair Pattern", "Canada", "140cm", DesignType.FREE, Category.STAIR, "assets/images/cats/cat_1.jpg", true, false),
    Design("6","Classic Iron Stair", "UK", "170cm", DesignType.TRENDING, Category.STAIR, "assets/images/cats/cat_1.jpg", true, true),

// ================== DOORS ==================
    Design("7","Classic Wooden Door", "Turkey", "210cm", DesignType.PREMIUM, Category.DOOR, "assets/images/cats/cat_1.jpg", true, false),
    Design("8","Islamic CNC Door", "Saudi", "220cm", DesignType.TRENDING, Category.DOOR, "assets/images/cats/cat_2.jpg", true, true),
    Design("9","Minimal Front Door", "USA", "200cm", DesignType.FREE, Category.DOOR, "assets/images/cats/cat_1.jpg", false, true),
    Design("10","Double Panel Door", "Germany", "230cm", DesignType.PREMIUM, Category.DOOR, "assets/images/cats/cat_1.jpg", true, false),
    Design("11","Luxury Carved Door", "Italy", "240cm", DesignType.TRENDING, Category.DOOR, "assets/images/cats/cat_1.jpg", true, true),
    Design("12","Steel Security Door", "UAE", "210cm", DesignType.FREE, Category.DOOR, "assets/images/cats/cat_1.jpg", false, false),
    Design("13","Modern Glass Door", "UK", "200cm", DesignType.PREMIUM, Category.DOOR, "assets/images/cats/cat_4.jpg", true, true),
    Design("14","Decorative Main Gate Door", "Pakistan", "250cm", DesignType.TRENDING, Category.DOOR, "assets/images/cats/cat_3.jpg", true, false),
    Design("15","Wood CNC Door", "Canada", "220cm", DesignType.FREE, Category.DOOR, "assets/images/cats/cat_2.jpg", false, true),

// ================== WINDOWS ==================
    Design("16","Laser Cut Window Panel", "Dubai", "150cm", DesignType.TRENDING, Category.WINDOW, "assets/images/hamsters/hamster_1.jpg", false, true),
    Design("17","Geometric Window Design", "Germany", "140cm", DesignType.FREE, Category.WINDOW, "assets/images/hamsters/hamster_2.jpg", true, false),
    Design("18","Arabic Style Window", "UAE", "160cm", DesignType.PREMIUM, Category.WINDOW, "assets/images/hamsters/hamster_3.jpg", true, true),
    Design("19","Modern Glass Window", "USA", "170cm", DesignType.FREE, Category.WINDOW, "assets/images/hamsters/hamster_4.jpg", false, false),

// ================== CLOCKS ==================
    Design("20","Decorative CNC Clock", "USA", "60cm", DesignType.FREE, Category.CLOCK, "assets/images/bunnies/bunny_2.jpg", false, false),
    Design("21","Modern Wall Clock", "UK", "70cm", DesignType.PREMIUM, Category.CLOCK, "assets/images/bunnies/bunny_1.jpg", true, true),
    Design("22","Wooden Laser Clock", "Canada", "65cm", DesignType.TRENDING, Category.CLOCK, "assets/images/bunnies/bunny_3.jpg", false, true),

// ================== WALL ==================
    Design("23","Wall Hanging Islamic Art", "Saudi", "80cm", DesignType.PREMIUM, Category.WALL, "assets/images/dogs/dog_1.jpg", true, true),
    Design("24","Floral Wall Panel", "Italy", "90cm", DesignType.FREE, Category.WALL, "assets/images/dogs/dog_2.jpg", false, false),
    Design("25","3D Wall Decoration", "France", "100cm", DesignType.TRENDING, Category.WALL, "assets/images/dogs/dog_3.jpg", true, true),
    Design("26","Modern Wall Frame", "USA", "85cm", DesignType.FREE, Category.WALL, "assets/images/dogs/dog_4.jpg", false, true),
    Design("27","Laser Cut Wall Art", "Germany", "95cm", DesignType.PREMIUM, Category.WALL, "assets/images/dogs/dog_5.jpg", true, false),
    Design("28","Arabic Calligraphy Panel", "UAE", "110cm", DesignType.TRENDING, Category.WALL, "assets/images/dogs/dog_6.jpg", true, true),
    Design("29","Wooden Wall Decor", "Canada", "90cm", DesignType.FREE, Category.WALL, "assets/images/dogs/dog_7.jpg", false, false),
  ];
}
