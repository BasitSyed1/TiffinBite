import 'package:flutter/material.dart';
import 'package:foodorder/data/models/catalog_model.dart';
import 'package:foodorder/data/services/database_service.dart';
import 'package:foodorder/shared/widgets/food_card_widget.dart';

class FastfoodPage extends StatefulWidget {
  const FastfoodPage({super.key});

  @override
  State<FastfoodPage> createState() => _FastfoodPageState();
}

class _FastfoodPageState extends State<FastfoodPage> {
  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final foodListings = await databaseService.fetchDataFromDB('fastfood');
    setState(() {
      listings = foodListings;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fast Food')),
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
