import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:foodorder/databse_service/catalogModel.dart';

class DatabaseService {

  final DatabaseReference firebaseDatabase = FirebaseDatabase.instance.ref('foodItems');
  Future<List<CatalogModel>> fetchDataFromDB(String Category) async{
    try{
      final snapshot = await firebaseDatabase.child(Category).get();
      if(snapshot.exists){
        final List<CatalogModel> listing = [];
        var data = snapshot.value;

        // Ensure the data is a Map before proceeding
        if(data is Map){
          data.forEach((key, value){
            if(value is Map){
              CatalogModel catalogModel = CatalogModel.fromMap(Map<String, dynamic>.from(value));
              listing.add(catalogModel);
            }
          });
          return listing;
        }else{
          print("Data is not in the expected format (Map). Received: ${data.runtimeType}");
          return [];
        }
      }
      else {
        print("No data found in the category: $Category");
        return [];
      }
    }catch(e){
      print("Error fetching data: $e");
      return [];
    }
  }

}