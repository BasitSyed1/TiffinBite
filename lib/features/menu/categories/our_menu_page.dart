import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/data/models/catalog_model.dart';
import 'package:foodorder/data/services/database_service.dart';
import 'package:foodorder/shared/widgets/food_card_widget.dart';

class OurMenuPage extends StatefulWidget {
  const OurMenuPage({super.key});

  @override
  State<OurMenuPage> createState() => _OurMenuPageState();
}

class _OurMenuPageState extends State<OurMenuPage> {
  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final foodListings = await databaseService.fetchDataFromDB('ourmenu');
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
        title: const Text('Our Menu'),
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
