import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDatabaseService {
  Future<DocumentReference> addFoodItems(
      Map<String, dynamic> itemInfoMap, String name) async {
    return await FirebaseFirestore.instance.collection(name).add(itemInfoMap);
  }
}
