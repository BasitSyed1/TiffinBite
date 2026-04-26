import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<StatefulWidget> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final user = FirebaseAuth.instance.currentUser;

  void _deleteOrder(String docId) async {
    await FirebaseFirestore.instance.collection('orders').doc(docId).delete();
  }

  void _clearAllOrders(List<DocumentSnapshot> orders) async {
    for (var order in orders) {
      await order.reference.delete();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        title: const Text('Order History'),
        centerTitle: true,
        backgroundColor: Colors.white70,
        elevation: 2,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: user!.uid)
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("You have no order history."));
          }

          final orders = snapshot.data!.docs;

          return Stack(
            children: [
              ListView.builder(
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  final data = order.data() as Map<String, dynamic>;

                  final status = (data['status'] ?? 'Pending') as String;
                  final location = (data['location'] ?? 'Unknown') as String;
                  final total = data['total'] ?? 0;
                  final payment =
                      (data['paymentMethod'] ?? 'Not specified') as String;
                  final time = (data['timestamp'] as Timestamp?)?.toDate();

                  IconData statusIcon;
                  Color statusColor;
                  switch (status) {
                    case 'Delivered':
                      statusIcon = Icons.check_circle;
                      statusColor = Colors.green;
                      break;
                    case 'Cancelled':
                      statusIcon = Icons.cancel;
                      statusColor = Colors.red;
                      break;
                    default:
                      statusIcon = Icons.hourglass_bottom;
                      statusColor = Colors.orange;
                  }

                  return Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    elevation: 3,
                    color: const Color(0xFFF3F3F3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(statusIcon, color: statusColor),
                              const SizedBox(width: 8),
                              Text(
                                'Status: $status',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: statusColor,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: () => _deleteOrder(order.id),
                                icon: const Icon(Icons.delete_forever,
                                    color: Colors.red),
                                tooltip: 'Delete this order',
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text('Location: $location'),
                          Text('Total: Rs $total'),
                          Text('Payment: $payment'),
                          if (time != null)
                            Text(
                              'Date: ${time.day}/${time.month}/${time.year} '
                              '${time.hour}:${time.minute.toString().padLeft(2, '0')}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          const SizedBox(height: 8),
                          const Text(
                            "Thank you for your order!",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: FloatingActionButton.extended(
                  backgroundColor: Colors.redAccent,
                  icon: const Icon(Icons.clear_all),
                  label: const Text("Clear All"),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text("Confirm"),
                        content: const Text(
                            "Are you sure you want to delete all orders?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () {
                              _clearAllOrders(orders);
                              Navigator.pop(ctx);
                            },
                            child: const Text("Yes"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
