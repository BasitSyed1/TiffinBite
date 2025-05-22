import 'package:flutter/material.dart';
import 'package:foodorder/pages/elements/headingtext.dart';

class Bottomsheet extends StatefulWidget {
  const Bottomsheet({super.key});

  @override
  State<Bottomsheet> createState() => _BottomsheetState();
}

class _BottomsheetState extends State<Bottomsheet> {
  bool isType = false;
  void onchange(){

  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(height: 20,),
          Headingtext(text: 'Confirm Your Order', 18),
          SizedBox(height: 10,),
          Container(
            height: 80,
            padding: const EdgeInsets.all(15.0),
            margin: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(child: Headingtext(text: 'Pay via Card', 16)),
                Icon(Icons.credit_card, size: 30, color: Colors.black,),
                SizedBox(width: 10,),
                Icon(Icons.circle_outlined),
                SizedBox(width: 10,),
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
            child: Row(
              children: [
                Expanded(child: Headingtext(text: 'Cash on Delivery', 16)),
                Icon(Icons.handshake_outlined, size: 30, color: Colors.black,),
                SizedBox(width: 10,),
                Icon(Icons.circle_outlined),
                SizedBox(width: 10,),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Expanded(
                child: TextButton(onPressed: () {

                },
                  child: const Text('Confirm Order'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
