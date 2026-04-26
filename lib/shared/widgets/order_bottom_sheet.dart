import 'package:flutter/material.dart';
import 'package:foodorder/shared/widgets/heading_text.dart';

class OrderBottomSheet extends StatefulWidget {
  const OrderBottomSheet({super.key});

  @override
  State<OrderBottomSheet> createState() => _OrderBottomSheetState();
}

class _OrderBottomSheetState extends State<OrderBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          const SizedBox(height: 20),
          const HeadingText(18, text: 'Confirm Your Order'),
          const SizedBox(height: 10),
          Container(
            height: 80,
            padding: const EdgeInsets.all(15.0),
            margin: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Expanded(child: HeadingText(16, text: 'Pay via Card')),
                Icon(Icons.credit_card, size: 30, color: Colors.black),
                SizedBox(width: 10),
                Icon(Icons.circle_outlined),
                SizedBox(width: 10),
              ],
            ),
          ),
          Container(
            height: 80,
            padding: const EdgeInsets.all(15.0),
            margin: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Expanded(child: HeadingText(16, text: 'Cash on Delivery')),
                Icon(Icons.handshake_outlined, size: 30, color: Colors.black),
                SizedBox(width: 10),
                Icon(Icons.circle_outlined),
                SizedBox(width: 10),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextButton(
                onPressed: () {},
                child: const Text('Confirm Order'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
