import 'package:ecommer_cnc/pet_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'design_provider.dart';
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Favorites ❤️"),
      ),
      body: Consumer<DesignProvider>(
        builder: (_, provider, __) {

          final favorites = provider.designs
              .where((d) => d.favorite)
              .toList();
          if (favorites.isEmpty) {
            return Center(
              child: Text(
                "No favorites yet 😢",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          /// ✅ GRID VIEW
          return GridView.builder(
            padding: EdgeInsets.all(12),
            itemCount: favorites.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (_, i) {
              return PetWidget(
                design: favorites[i],
                index: i,
              );
            },
          );
        },
      ),
    );
  }
}