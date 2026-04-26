import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/data/models/catalog_model.dart';
import 'package:foodorder/data/services/database_service.dart';
import 'package:foodorder/shared/widgets/food_card_widget.dart';

class VegetarianPage extends StatefulWidget {
  const VegetarianPage({super.key});

  @override
  State<VegetarianPage> createState() => _VegetarianPageState();
}

class _VegetarianPageState extends State<VegetarianPage> {
  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final foodListings = await databaseService.fetchDataFromDB('vegetarian');
    setState(() {
      listings = foodListings;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        title: const Text('Vegetarian'),
        elevation: 0,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: GridView.builder(
                itemCount: listings.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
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
