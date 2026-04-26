import 'package:flutter/material.dart';
import 'package:foodorder/data/models/catalog_model.dart';
import 'package:foodorder/data/services/database_service.dart';
import 'package:foodorder/shared/widgets/food_card_widget.dart';

class RicePage extends StatefulWidget {
  const RicePage({super.key});

  @override
  State<RicePage> createState() => _RicePageState();
}

class _RicePageState extends State<RicePage> {
  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final foodListings = await databaseService.fetchDataFromDB('rice');
    setState(() {
      listings = foodListings;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rice')),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: GridView.builder(
          padding: EdgeInsets.zero,
          itemCount: listings.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            childAspectRatio: 0.88,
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
