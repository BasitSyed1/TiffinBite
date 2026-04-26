import 'package:flutter/material.dart';

class FoodMenuPage extends StatelessWidget {
  FoodMenuPage({super.key});

  final List<String> categories = [
    'Fast Food',
    'Rice',
    'Breakfast',
    'Patient Menu',
  ];

  final List<Map<String, dynamic>> items = [
    {
      'image': 'https://via.placeholder.com/150',
      'name': 'Burger',
      'price': 5.99,
      'isDeal': true,
    },
    {
      'image': 'https://via.placeholder.com/150',
      'name': 'Fried Rice',
      'price': 7.49,
      'isDeal': false,
    },
    {
      'image': 'https://via.placeholder.com/150',
      'name': 'Omelette',
      'price': 3.00,
      'isDeal': true,
    },
    {
      'image': 'https://via.placeholder.com/150',
      'name': 'Boiled Veggies',
      'price': 4.20,
      'isDeal': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Food Menu'),
          bottom: TabBar(
            isScrollable: true,
            tabs: categories.map((cat) => Tab(text: cat)).toList(),
          ),
        ),
        body: TabBarView(
          children: categories.map((category) {
            return LayoutBuilder(
              builder: (context, constraints) {
                return GridView.count(
                  padding: const EdgeInsets.all(10),
                  crossAxisCount: constraints.maxWidth > 600 ? 4 : 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  children:
                      items.map((item) => FoodItemCard(item: item)).toList(),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}

class FoodItemCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const FoodItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(15)),
                child: Image.network(
                  item['image'],
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              if (item['isDeal'])
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    color: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    child: const Text(
                      'Deal',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(item['name'],
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('\$${item['price']}'),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Add to Cart'),
            ),
          ),
        ],
      ),
    );
  }
}
