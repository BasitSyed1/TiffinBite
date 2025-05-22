import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';

class Uploaddata extends StatefulWidget {
  const Uploaddata({super.key});

  @override
  State<Uploaddata> createState() => _UploaddataState();
}

class _UploaddataState extends State<Uploaddata> {

  TextEditingController name = new TextEditingController();

  Future <void> Uploadname() async{
    if(name.text.isNotEmpty){
      String id = randomAlphaNumeric(10);
      CollectionReference reference = FirebaseFirestore.instance.collection("items");
      try{
        //upload data to firebase
        await reference.doc(id).set({
          'name' : name.text,
          'created at' : Timestamp.now(),
        });
        name.clear();

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Name uploaded successfully!')),
        );
      }catch(e){
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload name: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("UPLOAD DATA TO FIREBASE",),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(height: 40,),
            Container(
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                color: Color(0xFFececf8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: name,
              decoration: InputDecoration(
                hintText: "Enter Item Name:",
                border: InputBorder.none,
              ),
                      ),
            ),
            ElevatedButton(onPressed: Uploadname,
                child: Text("Uplaod"))
          ],
        ),
      ),
    );
  }

}
