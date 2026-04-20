import 'package:ecommer_cnc/pet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'data.dart';
import 'design_provider.dart';

class CategoryList extends StatefulWidget {
  final Category category;

  const CategoryList({super.key, required this.category});

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  DesignType? selectedFilter; // 🔥 filter state

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DesignProvider>();

    /// 🔥 FILTER LOGIC
    final designs = provider.designs.where((d) {
      if (d.category != widget.category) return false;

      if (selectedFilter == null) return true;

      return d.type == selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.dark,

        title: Text(
          getCategoryName(widget.category),
          style: TextStyle(
            color: Colors.grey[800],
            fontWeight: FontWeight.bold,
          ),
        ),

        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey[800]),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔥 FILTER CHIPS (DRIBBBLE STYLE)
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              children: [
                buildFilterChip("All", null),
                buildFilterChip("Free", DesignType.FREE),
                buildFilterChip("Premium", DesignType.PREMIUM),
                buildFilterChip("Trending", DesignType.TRENDING),
              ],
            ),
          ),

          SizedBox(height: 10),

          /// 🔥 GRID
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 12),
              physics: BouncingScrollPhysics(),
              itemCount: designs.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (_, index) {
                final design = designs[index];

                return PetWidget(
                  design: design,
                  index: index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 CATEGORY NAME CLEAN
  String getCategoryName(Category category) {
    switch (category) {
      case Category.STAIR:
        return "Stairs";
      case Category.DOOR:
        return "Doors";
      case Category.WINDOW:
        return "Windows";
      case Category.CLOCK:
        return "Clocks";
      case Category.WALL:
        return "Wall Designs";
    }
  }

  /// 🔥 MODERN FILTER CHIP
  Widget buildFilterChip(String text, DesignType? type) {
    final isSelected = selectedFilter == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (selectedFilter == type) {
            selectedFilter = null; // toggle off
          } else {
            selectedFilter = type;
          }
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: isSelected ? Colors.blue : Colors.white,
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? Colors.blue.withValues(alpha: 0.4)
                  : Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[800],
                fontWeight: FontWeight.bold,
              ),
            ),

            if (isSelected) ...[
              SizedBox(width: 6),
              Icon(Icons.close, size: 16, color: Colors.white),
            ]
          ],
        ),
      ),
    );
  }
}