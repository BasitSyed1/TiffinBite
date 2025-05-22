import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/databse_service/catalogModel.dart';
import 'package:foodorder/databse_service/database_service.dart';
import 'package:foodorder/pages/Categories/breakfast.dart';
import 'package:foodorder/pages/Categories/fastfood.dart';
import 'package:foodorder/pages/Categories/nonveg.dart';
import 'package:foodorder/pages/Categories/ourmenu.dart';
import 'package:foodorder/pages/Categories/rice.dart';
import 'package:foodorder/pages/cartPage.dart';
import 'package:foodorder/pages/elements/foodcard_widget.dart';
import 'package:provider/provider.dart';
import 'Categories/vegetarian.dart';
import 'details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final DatabaseReference databaseReference = FirebaseDatabase.instance.ref();
  final List<String> fooditems = ['Shaheed Chawak', 'Abbas Plaza', 'Main Adda', "Guargwari Chawak"];

  String? selectedvalue;

  TextEditingController searchController = TextEditingController();
  List<Map<dynamic, dynamic>> allFoods = [];
  List<Map<dynamic, dynamic>> filteredFoods = [];
  List<Map<dynamic, dynamic>> suggestions = [];

  void selectSuggestion(String suggestion) {
    searchController.text = suggestion;
    searchFood(suggestion);
    suggestions.clear(); // Hide suggestion box after selection
  }

  void fetchAllFoods() {
    databaseReference.child('foodItems').once().then((event) {
      final data = event.snapshot.value as Map?;
      if (data != null) {
        allFoods.clear();
        data.forEach((categoryKey, categoryValue) {
          final categoryMap = categoryValue as Map?;
          if (categoryMap != null) {
            categoryMap.forEach((itemKey, itemValue) {
              allFoods.add(itemValue);
            });
          }
        });
        setState(() {
          filteredFoods = List.from(allFoods);
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    fetchSelectedLocation();
    fetchAllFoods(); // Load food data at startup
  }

  void searchFood(String query) {
    final results = allFoods.where((food) {
      final name = food['name']?.toLowerCase() ?? '';
      return name.contains(query.toLowerCase());
    }).toList();

    final suggestionResults =
        results.map((e) => e['name']?.toString() ?? '').toSet().toList();

    setState(() {
      filteredFoods = results;
      suggestions = List<Map<String, dynamic>>.from(suggestionResults);
    });
  }

  Future<void> saveSelectedLocation() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null && selectedvalue != null) {
        // Add location as a document in the 'selected_location' subcollection
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('selected_location')
            .add({
          'location': selectedvalue,
          'timestamp': FieldValue.serverTimestamp(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location saved successfully')),
        );
      }
    } catch (e) {
      print("Error saving location: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving location')),
      );
    }
  }
  // Fetch selected location from Firebase
  Future<void> fetchSelectedLocation() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        // Fetch the selected location from Firestore
        final docSnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('selected_location')
            .orderBy('timestamp', descending: true)
            .limit(1)
            .get();

        if (docSnapshot.docs.isNotEmpty) {
          setState(() {
            selectedvalue = docSnapshot.docs.first['location']; // Set the selected value
          });
        }
      }
    } catch (e) {
      print('Error fetching selected location: $e');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 15, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(CupertinoIcons.location, size: 20),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivery To',
                            style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.sp),
                          ),
                          DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedvalue,
                              items: fooditems
                                  .map((item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: const TextStyle(
                                            fontSize: 18, color: Colors.black),
                                      )))
                                  .toList(),
                              onChanged: ((value) {
                                setState(() {
                                  selectedvalue = value;
                                });
                                saveSelectedLocation(); // Save to Firebase
                              }),
                              dropdownColor: Colors.white,
                              hint:  Text(
                                selectedvalue ?? 'Select Location',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700),
                              ),
                              icon: const Icon(
                                Icons.arrow_drop_down,
                                size: 36,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                        onTap: () {}, child: Icon(Icons.notifications_rounded)),
                  ],
                ),
              ),

              Column(
                children: [
                  // Search Field Container
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        labelText: 'Search food...',
                        border: InputBorder.none,
                        suffixIcon: Icon(Icons.search),
                      ),
                      onChanged: (query) {
                        if (query.isNotEmpty) {
                          filteredFoods = allFoods
                              .where((item) => (item['name'] ?? '')
                                  .toString()
                                  .toLowerCase()
                                  .contains(query.toLowerCase()))
                              .toList();
                        } else {
                          filteredFoods.clear();
                        }
                        setState(() {});
                      },
                    ),
                  ),

                  // Filtered Results Below
                  if (searchController.text.isNotEmpty &&
                      filteredFoods.isNotEmpty)
                    ListView.builder(
                      itemCount: filteredFoods.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final food = filteredFoods[index];
                        final int price =
                            int.tryParse(food['price'].toString()) ?? 0;
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 8),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage:
                                  NetworkImage(food['imageUrl'] ?? ''),
                            ),
                            title: Text(
                              food['name'] ?? '',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(food['description'] ?? ''),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => Details(
                                    image: food['imageUrl'] ?? '',
                                    name: food['name'] ?? '',
                                    desc: food['description'] ?? '',
                                    price: price,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                ],
              ),
              // Ad card
              Container(
                height: 130.w,
                width: double.infinity,
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Color(0xFF0E1B25),
                    borderRadius: BorderRadius.circular(12.r)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    'assets/images/adcard.webp',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 5.0),
              // Additional widgets
              showitem(),
              // Our Special header
              Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Our Special',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                            fontSize: 15.sp),
                      ),
                    ],
                  )),
              // Special Items
              Container(
                  margin:
                      EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 5),
                  child: specialItems()),
            ],
          ),
        ),
      ),
    );
  }

  Widget showitem() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Ourmenu()));
          },
          child: Container(
            width: 81,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30.r,
                  backgroundColor: Color(0xFFF1F1F1),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Image.asset(
                      'assets/images/food.png',
                      height: 35.h,
                      width: 35.w,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Our Menu",
                    style:
                        TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Fastfood()));
          },
          child: Container(
            width: 81,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30.r,
                  backgroundColor: Color(0xFFF1F1F1),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Image.asset(
                      'assets/images/fastfood.png',
                      height: 35.h,
                      width: 35.w,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Fast Food",
                    style:
                        TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Rice()));
          },
          child: Container(
            width: 81,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30.r,
                  backgroundColor: Color(0xFFF1F1F1),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Image.asset(
                      'assets/images/biryani.png',
                      height: 35.h,
                      width: 35.w,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Rice",
                    style:
                        TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Breakfast()));
          },
          child: Container(
            width: 81,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30.r,
                  backgroundColor: Color(0xFFF1F1F1),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Image.asset(
                      'assets/images/egg.png',
                      height: 35.h,
                      width: 35.w,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Break Fast",
                    style:
                        TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget specialItems() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Vegetarian()));
          },
          child: Container(
            height: 150,
            width: 150,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                Image.asset(
                  'assets/images/vegetable.png',
                  width: 50,
                  height: 50,
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  'Vegetarian',
                  style:
                      TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Nonveg()));
          },
          child: Container(
            height: 150,
            width: 150,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                Image.asset(
                  'assets/images/nonveg.png',
                  width: 50,
                  height: 50,
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  'Non-vegetarian',
                  style:
                      TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
