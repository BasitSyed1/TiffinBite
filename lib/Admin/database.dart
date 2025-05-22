import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods{
  Future addFoodItems(Map<String, dynamic>iteminfoMap, String name) async{
      return await FirebaseFirestore.instance.collection(name)
          .add(iteminfoMap);
  }
}