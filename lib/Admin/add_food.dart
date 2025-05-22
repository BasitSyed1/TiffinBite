import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:foodorder/Admin/database.dart';
import 'package:image_picker/image_picker.dart';
import 'package:random_string/random_string.dart';
class AddFood extends StatefulWidget {
  const AddFood({super.key});

  @override
  State<AddFood> createState() => _AddFoodState();
}

class _AddFoodState extends State<AddFood> {

    final List<String>fooditems=['ourmenu','breakfast', "fastfood", "rice", 'nonveg', 'vegetarian', ];

    String? selectedvalue;

  TextEditingController nameController = new TextEditingController();
  TextEditingController descraptionController = new TextEditingController();
  TextEditingController priceController = new TextEditingController();
  TextEditingController timedurationController = new TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ImagePicker _picker = ImagePicker();

  File? selectedimage;
  Future getImage()async{
    var Image = await _picker.pickImage(source: ImageSource.gallery);
    selectedimage = File(Image!.path);
    setState(() {

    });

  }

    uploadItem() async {
      if (selectedimage != null &&
          nameController.text.isNotEmpty &&
          descraptionController.text.isNotEmpty &&
          priceController.text.isNotEmpty &&
          selectedvalue != null) {

        String addId = randomAlphaNumeric(10);
        Reference firebaseStorageRef =
        FirebaseStorage.instance.ref().child("foodImages").child(addId);

        UploadTask task = firebaseStorageRef.putFile(selectedimage!);
        var downloadUrl = await (await task).ref.getDownloadURL();

        Map<String, dynamic> addItems = {
          "id": addId, // Unique ID
          "Image": downloadUrl,
          "name": nameController.text,
          "description": descraptionController.text,
          "price": priceController.text,
          "category": selectedvalue,
          "timestamp": ServerValue.timestamp, // Store timestamp
        };

        // Add data inside the selected category
        DatabaseReference dbRef = FirebaseDatabase.instance
            .ref()
            .child("foodItems")
            .child(selectedvalue!); // Category-based path

        await dbRef.child(addId).set(addItems).then((_) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
              "Successfully uploaded inside category!",
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
          ));

          // ✅ Clear all fields and selected values
          nameController.clear();
          descraptionController.clear();
          priceController.clear();

          setState(() {
            selectedvalue = null;
            selectedimage = null;
          });

          // ✅ Optionally reset the form if you're using Form with validators
          _formKey.currentState?.reset();
        });


      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            "Please fill all fields and select an image.",
            style: TextStyle(fontSize: 16, color: Colors.red),
          ),
        ));
      }
    }

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black,),
        centerTitle: true,
        title: const Text("Add Items", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w700),),
      ),
      body: Container(
      margin: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 30),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(alignment: Alignment.topLeft,
                child: const Text("Upload The Item Image", style: TextStyle(color: Colors.black, fontSize: 18
                )),
              ),
             const SizedBox(height: 20),
              selectedimage==null?GestureDetector(
                onTap: (){
                  getImage();
                },
                child: Center(
                  child: Material(
                    elevation: 4.0,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.camera_alt_outlined),
                    ),
                  ),
                ),
              ):
              Center(
                child: Material(
                  elevation: 4.0,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Image.file(selectedimage!, fit: BoxFit.cover,),
                  ),
                ),
              ),
          const SizedBox(height: 30,),
              Container(
                  alignment: Alignment.topLeft,
                  child: const Text("Enter Item Name", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black,))),
              const SizedBox(height: 10,),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: const Color(0xFFececf8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Enter The Item Name",

                  ),
                ),
              ),
              const SizedBox(height: 20,),
              Container(
                  alignment: Alignment.topLeft,
                  child: const Text("Enter Description", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black,))),
              const SizedBox(height: 10,),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: const Color(0xFFececf8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  maxLines: 6,
                  controller: descraptionController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Enter Description",

                  ),
                ),
              ),
              const SizedBox(height: 20,),
              Container(alignment:Alignment.topLeft,child: const Text("Enter Price", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black,))),
              const SizedBox(height: 10,),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: const Color(0xFFececf8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: priceController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Enter Price",
                  ),
                ),
              ),

              const SizedBox(height: 20,),
              Container(alignment:Alignment.topLeft,child: const Text("Select Catogary", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black,))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: const Color(0xFFececf8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child:DropdownButton<String>
                    (value: selectedvalue,
                    items: fooditems.map((item) => DropdownMenuItem<String>(
                      value:item,
                      child: Text(item, style: const TextStyle(fontSize: 18, color: Colors.black),))).toList(),
                    onChanged:((value)=>setState(() {
                      selectedvalue = value;
                  })),
                      dropdownColor: Colors.white,
                      hint: const Text("Select Category", style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: FontWeight.w700),),
                      icon: const Icon(Icons.arrow_drop_down, size: 36, color: Colors.black,),

                  ),
                ),
              ),
              const SizedBox(height: 20,),
              GestureDetector(
                onTap: (){
                  uploadItem();
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text("Add", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 18),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
