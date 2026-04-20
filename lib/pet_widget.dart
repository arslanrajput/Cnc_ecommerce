import 'package:ecommer_cnc/pet_detail.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

import 'data.dart';
import 'design_provider.dart';
class PetWidget extends StatefulWidget {
  final Design design;
  final int? index;

  const PetWidget({super.key, required this.design, required this.index});

  @override
  State<PetWidget> createState() => _PetWidgetState();
}

class _PetWidgetState extends State<PetWidget> {
  @override
  Widget build(BuildContext context) {
    final design = widget.design;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PetDetail(design: design),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
            bottomRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
          ),
          border: Border.all(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
        margin: EdgeInsets.only(
          right: widget.index != null ? 16 : 0,
          left: widget.index == 0 ? 16 : 0,
          bottom: 16,
        ),
        width: 220,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            /// 🔥 IMAGE + FAVORITE
            Expanded(
              child: Stack(
                children: [

                  Hero(
                    tag: design.id,
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(design.imageUrl),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  /// ❤️ FAVORITE BUTTON
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          print("Tapped ❤️");

                          context.read<DesignProvider>().toggleFavorite(design);
                        },
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: design.favorite
                                ? Colors.red.shade400
                                : Colors.white,
                          ),
                          child: Icon(
                            Icons.favorite,
                            size: 16,
                            color: design.favorite
                                ? Colors.white
                                : Colors.grey.shade400,
                          ),
                        ),
                      ),
                    ),
                  ),                ],
              ),
            ),

            /// 🔽 DETAILS
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Container(
                    decoration: BoxDecoration(
                      color: design.type == DesignType.FREE
                          ? Colors.orange.shade100
                          : design.type == DesignType.PREMIUM
                          ? Colors.red.shade100
                          : Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Text(
                      design.type.name,
                      style: TextStyle(
                        color: design.type == DesignType.FREE
                            ? Colors.orange
                            : design.type == DesignType.PREMIUM
                            ? Colors.red
                            : Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    design.title,
                    style: TextStyle(
                      color: Colors.grey.shade800,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(Icons.location_on,
                          color: Colors.grey.shade600, size: 18),

                      SizedBox(width: 4),

                      Expanded(
                        child: Text(
                          "${design.location} (${design.size}cm)",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}