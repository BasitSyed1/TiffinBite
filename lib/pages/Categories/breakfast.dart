import 'package:flutter/material.dart';

import '../../databse_service/catalogModel.dart';
import '../../databse_service/database_service.dart';
import '../elements/foodcard_widget.dart';

class Breakfast extends StatefulWidget {
  @override
  State<Breakfast> createState() => _Breakfast();
}
class _Breakfast extends State<Breakfast> {

  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    fetchData();
  }

  Future<void> fetchData() async {
    List<CatalogModel> _foodListings =
    await databaseService.fetchDataFromDB('breakfast');
    setState(() {
      listings = _foodListings;
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Breakfast'),),
      body: Expanded(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            itemCount: listings.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            itemBuilder: (context, index){
              var listing = listings[index];
              return FoodcardWidget(
                image: listing.image,
                itemName: listing.itemName,
                price: listing.price,
                desc: listing.desc,
                tag: 'foodImage',
              );
            },
          ),
        ),
      ),
    );
  }
}