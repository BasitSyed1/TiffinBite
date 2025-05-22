import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../databse_service/catalogModel.dart';
import '../../databse_service/database_service.dart';
import '../elements/foodcard_widget.dart';

class Vegetarian extends StatefulWidget {
  const Vegetarian({super.key});

  @override
  State<Vegetarian> createState() => _VegetarianState();
}

class _VegetarianState extends State<Vegetarian> {
  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    fetchData();
  }

  Future<void> fetchData() async {
    List<CatalogModel> _foodListings =
    await databaseService.fetchDataFromDB('vegetarian');
    setState(() {
      listings = _foodListings;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Color(0xFFF7F7F7),
        title: Text('Vegetarian'),
        elevation: 0,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        child: GridView.builder(
          itemCount: listings.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            childAspectRatio: 0.88,// Adjust to fit card height
          ),
          itemBuilder: (context, index) {
            var listing = listings[index];
            return FoodcardWidget(
              image: listing.image,
              itemName: listing.itemName,
              price: listing.price,
              desc: listing.desc,
              tag: 'foodImage-${index}', // Unique tag
            );
          },
        ),
      ),
    );
  }
}
