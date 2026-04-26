import 'package:flutter/material.dart';
import 'package:foodorder/data/models/catalog_model.dart';
import 'package:foodorder/data/services/database_service.dart';
import 'package:foodorder/shared/widgets/food_card_widget.dart';

class BreakfastPage extends StatefulWidget {
  const BreakfastPage({super.key});

  @override
  State<BreakfastPage> createState() => _BreakfastPageState();
}

class _BreakfastPageState extends State<BreakfastPage> {
  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final foodListings = await databaseService.fetchDataFromDB('breakfast');
    setState(() {
      listings = foodListings;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Breakfast')),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: GridView.builder(
          padding: EdgeInsets.zero,
          itemCount: listings.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemBuilder: (context, index) {
            var listing = listings[index];
            return FoodCardWidget(
              image: listing.image,
              itemName: listing.itemName,
              price: listing.price,
              desc: listing.desc,
              tag: 'foodImage-$index',
            );
          },
        ),
      ),
    );
  }
}
