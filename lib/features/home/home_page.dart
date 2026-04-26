import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/features/menu/categories/breakfast_page.dart';
import 'package:foodorder/features/menu/categories/fastfood_page.dart';
import 'package:foodorder/features/menu/categories/nonveg_page.dart';
import 'package:foodorder/features/menu/categories/our_menu_page.dart';
import 'package:foodorder/features/menu/categories/rice_page.dart';
import 'package:foodorder/features/menu/categories/vegetarian_page.dart';
import 'package:foodorder/features/menu/details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DatabaseReference databaseReference = FirebaseDatabase.instance.ref();
  final List<String> locations = [
    'Shaheed Chawak',
    'Abbas Plaza',
    'Main Adda',
    'Guargwari Chawak',
  ];

  String? selectedvalue;

  TextEditingController searchController = TextEditingController();
  List<Map<dynamic, dynamic>> allFoods = [];
  List<Map<dynamic, dynamic>> filteredFoods = [];
  List<Map<dynamic, dynamic>> suggestions = [];

  void selectSuggestion(String suggestion) {
    searchController.text = suggestion;
    searchFood(suggestion);
    suggestions.clear();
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
    fetchAllFoods();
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
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('selected_location')
            .add({
          'location': selectedvalue,
          'timestamp': FieldValue.serverTimestamp(),
        });

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location saved successfully')),
        );
      }
    } catch (e) {
      debugPrint("Error saving location: $e");
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error saving location')),
      );
    }
  }

  Future<void> fetchSelectedLocation() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final docSnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('selected_location')
            .orderBy('timestamp', descending: true)
            .limit(1)
            .get();

        if (docSnapshot.docs.isNotEmpty && mounted) {
          setState(() {
            selectedvalue = docSnapshot.docs.first['location'];
          });
        }
      }
    } catch (e) {
      debugPrint('Error fetching selected location: $e');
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
                    const Icon(CupertinoIcons.location, size: 20),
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
                              fontSize: 12.sp,
                            ),
                          ),
                          DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedvalue,
                              items: locations
                                  .map((item) => DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(
                                          item,
                                          style: const TextStyle(
                                              fontSize: 18,
                                              color: Colors.black),
                                        ),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedvalue = value;
                                });
                                saveSelectedLocation();
                              },
                              dropdownColor: Colors.white,
                              hint: Text(
                                selectedvalue ?? 'Select Location',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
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
                      onTap: () {},
                      child: const Icon(Icons.notifications_rounded),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: searchController,
                      decoration: const InputDecoration(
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
                  if (searchController.text.isNotEmpty &&
                      filteredFoods.isNotEmpty)
                    ListView.builder(
                      itemCount: filteredFoods.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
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
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(food['description'] ?? ''),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailsPage(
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
              Container(
                height: 130.w,
                width: double.infinity,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E1B25),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    'assets/images/adcard.webp',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 5.0),
              _buildCategoryRow(),
              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                alignment: Alignment.topLeft,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Our Special',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                    top: 10, left: 10, right: 10, bottom: 5),
                child: _buildSpecialItems(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _categoryTile(
          label: 'Our Menu',
          asset: 'assets/images/food.png',
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const OurMenuPage())),
        ),
        _categoryTile(
          label: 'Fast Food',
          asset: 'assets/images/fastfood.png',
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const FastfoodPage())),
        ),
        _categoryTile(
          label: 'Rice',
          asset: 'assets/images/biryani.png',
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const RicePage())),
        ),
        _categoryTile(
          label: 'Break Fast',
          asset: 'assets/images/egg.png',
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const BreakfastPage())),
        ),
      ],
    );
  }

  Widget _categoryTile({
    required String label,
    required String asset,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 81,
        child: Column(
          children: [
            CircleAvatar(
              radius: 30.r,
              backgroundColor: const Color(0xFFF1F1F1),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Image.asset(
                  asset,
                  height: 35.h,
                  width: 35.w,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                label,
                style:
                    TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialItems() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _specialTile(
          label: 'Vegetarian',
          asset: 'assets/images/vegetable.png',
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const VegetarianPage())),
        ),
        _specialTile(
          label: 'Non-vegetarian',
          asset: 'assets/images/nonveg.png',
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const NonvegPage())),
        ),
      ],
    );
  }

  Widget _specialTile({
    required String label,
    required String asset,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150,
        width: 150,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F4F4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset(asset, width: 50, height: 50),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
