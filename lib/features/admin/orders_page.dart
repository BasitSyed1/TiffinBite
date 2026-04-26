import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Orders'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No orders found"));
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final data = order.data() as Map<String, dynamic>;
              final items = data['items'] as List;
              final location = data['location'];
              final total = data['total'];
              final payment = data['paymentMethod'];
              final userName = data.containsKey('userName')
                  ? data['userName']
                  : 'No Name';
              final status =
                  data.containsKey('status') ? data['status'] : 'Pending';
              final time = (data['timestamp'] as Timestamp?)?.toDate();

              return Container(
                margin: const EdgeInsets.symmetric(
                    vertical: 8, horizontal: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Status: $status',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: status == 'Delivered'
                                ? Colors.green
                                : status == 'Cancelled'
                                    ? Colors.red
                                    : Colors.orange,
                          ),
                        ),
                        Text(
                          'Name: $userName',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Order at: $location',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    Text('Payment: $payment',
                        style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 4),
                    Text('Total: Rs $total',
                        style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 10),
                    const Text('Items:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    ...items.map((item) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 8.0, top: 2),
                        child: Text(
                          '${item['itemName']} x${item['quantity']} = Rs ${item['price'] * item['quantity']}',
                          style: const TextStyle(fontSize: 14),
                        ),
                      );
                    }),
                    const SizedBox(height: 10),
                    if (time != null)
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          '${time.day}/${time.month}/${time.year} ${time.hour}:${time.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey),
                        ),
                      ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green),
                          onPressed: status == 'Delivered'
                              ? null
                              : () async {
                                  final messenger =
                                      ScaffoldMessenger.of(context);
                                  await FirebaseFirestore.instance
                                      .collection('orders')
                                      .doc(order.id)
                                      .update({'status': 'Delivered'});
                                  messenger.showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'Order marked as Delivered.')),
                                  );
                                },
                          child: const Text('Delivered'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red),
                          onPressed: status == 'Cancelled'
                              ? null
                              : () async {
                                  final messenger =
                                      ScaffoldMessenger.of(context);
                                  await FirebaseFirestore.instance
                                      .collection('orders')
                                      .doc(order.id)
                                      .update({'status': 'Cancelled'});
                                  messenger.showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'Order marked as Cancelled')),
                                  );
                                },
                          child: const Text('Cancel'),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
