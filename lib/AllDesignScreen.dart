import 'dart:async';

import 'package:ecommer_cnc/pet_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data.dart';
import 'design_provider.dart';
import 'favorites_screen.dart';

class AllDesignScreen extends StatefulWidget {


  @override
  State<AllDesignScreen> createState() => _AllDesignScreenState();
}

class _AllDesignScreenState extends State<AllDesignScreen> {

  List<Design> allDesigns = [];
  List<Design> visibleDesigns = [];

  Category? selectedCategory;
  DesignType? selectedType;

  String searchQuery = "";

  late bool favorite;
  int page = 1;
  int limit = 10;
  bool isLoading = false;
  Timer? _debounce;

  String selectedSort = "Newest"; // default

  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    final provider = context.read<DesignProvider>(); // ✅ get provider
    allDesigns = provider.designs;

    applyFilters();

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        loadMore();
      }
    });
  }

  void applyFilters() {
    final provider = context.read<DesignProvider>();
    List<Design> temp = provider.designs; // ✅ always fresh data

    /// 🔍 SEARCH
    if (searchQuery.isNotEmpty) {
      temp = temp.where((d) =>
          d.title.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }

    /// 📦 CATEGORY
    if (selectedCategory != null) {
      temp = temp.where((d) => d.category == selectedCategory).toList();
    }

    /// 💎 TYPE
    if (selectedType != null) {
      temp = temp.where((d) => d.type == selectedType).toList();
    }

  /*  /// 📊 SORT
    if (selectedSort == "Newest") {
      temp = temp.where((d) => d.newest).toList() +
          temp.where((d) => !d.newest).toList();
    }*/

    visibleDesigns = temp.take(page * limit).toList();

    setState(() {});
  }

  /// 🔄 PAGINATION
  void loadMore() {
    if (isLoading) return;

    setState(() => isLoading = true);

    Future.delayed(Duration(milliseconds: 500), () {
      page++;
      applyFilters();
      isLoading = false;
    });
  }

  Widget buildSearch() {
    return Padding(
      padding: EdgeInsets.all(12),
      child: TextField(
        onChanged: (value) {

          /// ⏳ DEBOUNCE LOGIC
          if (_debounce?.isActive ?? false) _debounce!.cancel();

          _debounce = Timer(Duration(milliseconds: 400), () {
            searchQuery = value;
            page = 1;
            applyFilters();
          });
        },
        decoration: InputDecoration(
          hintText: "Search designs...",
          prefixIcon: Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget buildFilters() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [

          /// CATEGORY
          Expanded(
            child: DropdownButton<Category?>(
              isExpanded: true,
              hint: Text("Category"),
              value: selectedCategory,
              onChanged: (val) {
                selectedCategory = val;
                page = 1;
                applyFilters();
              },
              items: [
                DropdownMenuItem(value: null, child: Text("All")),
                ...Category.values.map((c) => DropdownMenuItem(
                  value: c,
                  child: Text(c.name),
                ))
              ],
            ),
          ),

          SizedBox(width: 10),

          /// TYPE
          Expanded(
            child: DropdownButton<DesignType?>(
              isExpanded: true,
              hint: Text("Type"),
              value: selectedType,
              onChanged: (val) {
                selectedType = val;
                page = 1;
                applyFilters();
              },
              items: [
                DropdownMenuItem(value: null, child: Text("All")),
                ...DesignType.values.map((t) => DropdownMenuItem(
                  value: t,
                  child: Text(t.name),
                ))
              ],
            ),
          ),

          SizedBox(width: 10),

         /* /// 📊 SORT
          Expanded(
            child: DropdownButton<String>(
              isExpanded: true,
              value: selectedSort,
              onChanged: (val) {
                selectedSort = val!;
                page = 1;
                applyFilters();
              },
              items: ["Newest", "Premium", "Free"]
                  .map((s) => DropdownMenuItem(
                value: s,
                child: Text(s),
              ))
                  .toList(),
            ),
          ),*/
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All Designs"),
        actions: [
          IconButton(
            icon: Icon(
              Icons.favorite,
              color: Colors.red,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritesScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [

          /// 🔍 SEARCH
          buildSearch(),

          /// 🎛 FILTERS
          buildFilters(),

          /// 📦 GRID
          Expanded(
            child: GridView.builder(
              controller: scrollController,
              padding: EdgeInsets.all(12),
              itemCount: visibleDesigns.length + 1,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, i) {
                if (i == visibleDesigns.length) {
                  return isLoading
                      ? Center(child: CircularProgressIndicator())
                      : SizedBox();
                }
                return Consumer<DesignProvider>(
                  builder: (_, provider, __) {
                    return PetWidget(
                      design: visibleDesigns[i],
                      index: i,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    scrollController.dispose();
    super.dispose();
  }
}