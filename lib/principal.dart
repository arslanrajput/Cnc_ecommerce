import 'package:ecommer_cnc/pet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'AllDesignScreen.dart';
import 'category_list.dart';
import 'data.dart';
import 'design_provider.dart';

class Principal extends StatefulWidget {
  @override
  _PrincipalState createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  @override
  Widget build(BuildContext context) {
    final design = context.watch<DesignProvider>().filteredDesigns;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: Icon(Icons.menu, color: Colors.grey.shade800),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none, color: Colors.grey.shade800),
          ),
        ],
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔥 HEADER
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Discover CNC",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                "Premium Designs for Your Projects",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
              ),
            ),

            /// 🔍 SEARCH
            Padding(
              padding: EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: (value) {
                    context.read<DesignProvider>().setSearch(value);
                  },
                  decoration: InputDecoration(
                    hintText: "Search CNC designs...",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            /// 📦 CATEGORY TITLE
            sectionTitle("Categories"),

            /// 📦 CATEGORY GRID
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child:GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                children: Category.values.map((cat) {
                  return buildCategory(
                    cat,
                    categoryNames[cat]!,
                    getCategoryColor(cat),
                  );
                }).toList(),
              )
            ),

            /// 🆕 NEWEST
            sectionTitle("Newest Designs"),

            SizedBox(
              height: 260,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: buildNewestPet(design),
              ),
            ),

            sectionTitle(
              "Explore Designs",
              onSeeAll: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AllDesignScreen()),
                );
              },
            ),
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              padding: EdgeInsets.all(12),
              children: design
                  .where((d) => d.type == DesignType.TRENDING)
                  .take(6)
                  .map((d) => PetWidget(design: d, index: null))
                  .toList(),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// 🧱 SECTION TITLE
  Widget sectionTitle(String title, {VoidCallback? onSeeAll}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Text(
                "See All",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// 📦 CATEGORY CARD (MODERN)
  Widget buildCategory(Category category, String name, Color color) {
    return GestureDetector(
      onTap: () {
        context.read<DesignProvider>().setCategory(category);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CategoryList(category: category)),
        );
      },
      child: Container(
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: color.withValues(alpha: 0.1),
        ),
        child: Row(
          children: [
            Icon(Icons.category, color: color),

            SizedBox(width: 10),

            Text(
              name,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> buildNewestPet(List<Design> design) {
    return design
        .where((d) => d.newest)
        .take(10)
        .toList()
        .asMap()
        .entries
        .map((entry) => PetWidget(design: entry.value, index: entry.key))
        .toList();
  }
}
