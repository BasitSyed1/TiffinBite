import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';

class UploadDataPage extends StatefulWidget {
  const UploadDataPage({super.key});

  @override
  State<UploadDataPage> createState() => _UploadDataPageState();
}

class _UploadDataPageState extends State<UploadDataPage> {
  TextEditingController name = TextEditingController();

  Future<void> uploadName() async {
    if (name.text.isNotEmpty) {
      String id = randomAlphaNumeric(10);
      CollectionReference reference =
          FirebaseFirestore.instance.collection("items");
      try {
        await reference.doc(id).set({
          'name': name.text,
          'created at': Timestamp.now(),
        });
        name.clear();

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Name uploaded successfully!')),
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload name: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("UPLOAD DATA TO FIREBASE")),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            const SizedBox(height: 40),
            Container(
              margin: const EdgeInsets.all(15),
              padding:
                  const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFececf8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: name,
                decoration: const InputDecoration(
                  hintText: "Enter Item Name:",
                  border: InputBorder.none,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: uploadName,
              child: const Text("Upload"),
            ),
          ],
        ),
      ),
    );
  }
}
