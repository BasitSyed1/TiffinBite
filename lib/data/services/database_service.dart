import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:foodorder/data/models/catalog_model.dart';

class DatabaseService {
  final DatabaseReference firebaseDatabase =
      FirebaseDatabase.instance.ref('foodItems');

  Future<List<CatalogModel>> fetchDataFromDB(String category) async {
    try {
      final snapshot = await firebaseDatabase.child(category).get();
      if (snapshot.exists) {
        final List<CatalogModel> listing = [];
        var data = snapshot.value;

        if (data is Map) {
          data.forEach((key, value) {
            if (value is Map) {
              CatalogModel catalogModel =
                  CatalogModel.fromMap(Map<String, dynamic>.from(value));
              listing.add(catalogModel);
            }
          });
          return listing;
        } else {
          debugPrint(
              "Data is not in the expected format (Map). Received: ${data.runtimeType}");
          return [];
        }
      } else {
        debugPrint("No data found in the category: $category");
        return [];
      }
    } catch (e) {
      debugPrint("Error fetching data: $e");
      return [];
    }
  }
}
