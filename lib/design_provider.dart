import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import 'data.dart';

class DesignProvider extends ChangeNotifier {
  List<Design> designs = getDesignList();

  DesignProvider() {
    loadDesigns();
  }

  void loadDesigns() {
    final box = Hive.box('favorites');

    designs = getDesignList();

    for (var d in designs) {
      d.favorite = box.containsKey(d.imageUrl);
    }

    notifyListeners();
  }

  void toggleFavorite(Design design) {
    final index = designs.indexWhere((d) => d.id == design.id);

    if (index != -1) {
      final box = Hive.box('favorites');
      designs[index].favorite = !designs[index].favorite;

      final isFav = designs[index].favorite;

      if (isFav) {
        box.put(designs[index].imageUrl, true);
      } else {
        box.delete(designs[index].imageUrl);
      }

      notifyListeners();
    }
  }

  String searchQuery = "";
  Category? selectedCategory;

  void setSearch(String value) {
    searchQuery = value;
    notifyListeners();
  }

  void setCategory(Category category) {
    selectedCategory = category;
    notifyListeners();
  }
  List<Design> get filteredDesigns {
    return designs.where((d) {
      final matchCategory =
          selectedCategory == null || d.category == selectedCategory;

      final matchSearch =
      d.title.toLowerCase().contains(searchQuery.toLowerCase());

      return matchCategory && matchSearch;
    }).toList();
  }

/*
  void toggleFavorite(Design design) {
    final index = designs.indexWhere((d) => d.id == design.id);

    if (index != -1) {
      designs[index].favorite = !designs[index].favorite;

      final box = Hive.box('favorites');



      design.favorite = !design.favorite;

      if (design.favorite) {
        box.put(design.imageUrl, true);
      } else {
        box.delete(design.imageUrl);
      }

      notifyListeners(); // 🔥 update UI
    }
  }
*/



  List<Design> get favorites {
    return designs.where((d) => d.favorite).toList();
  }
}
