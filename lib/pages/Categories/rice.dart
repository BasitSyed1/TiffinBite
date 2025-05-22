import 'package:flutter/material.dart';

import '../../databse_service/catalogModel.dart';
import '../../databse_service/database_service.dart';
import '../elements/foodcard_widget.dart';

class Rice extends StatefulWidget {
  const Rice({super.key});

  @override
  State<Rice> createState() => _RiceState();
}

class _RiceState extends State<Rice> {
  List<CatalogModel> listings = [];
  bool isLoading = true;
  DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    fetchData();
  }

  Future<void> fetchData() async {
    List<CatalogModel> _foodListings =
    await databaseService.fetchDataFromDB('rice');
    setState(() {
      listings = _foodListings;
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rice'),),
      body: Expanded(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            itemCount: listings.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 0.88,
            ),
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
