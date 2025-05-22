import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodorder/Provider/cartprovider.dart';
import 'package:foodorder/pages/elements/cartcard_Widget.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<CartProvider>(context, listen: false).fetchCartData();
    });
  }

  Future<void> _confirmAndPlaceOrder(CartProvider provider) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Order'),
        content: const Text('Are you sure you want to place this order?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (result == true) {
      await placeOrder(provider);
    }
  }

  Future<void> placeOrder(CartProvider provider) async {
    final user = provider.auth.currentUser;
    if (user == null) return;

    setState(() => isLoading = true);

    try {
      // Fetch user details
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final userName = userDoc.data()?['name'] ?? 'No Name';
      final userPhone = userDoc.data()?['phone'] ?? 'No Phone';

      // Fetch latest selected location from the 'selected_location' subcollection
      final locationSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('selected_location')
          .limit(1) // Fetch the first location, no ordering required
          .get();

      // Debug: Print the snapshot and data
      print(
          'Location Snapshot: ${locationSnapshot.docs.isNotEmpty ? locationSnapshot.docs.first.data() : 'No location found'}');

      final location = locationSnapshot.docs.isNotEmpty
          ? locationSnapshot.docs.first.data()['location'] ?? ''
          : '';

      if (location.trim().isEmpty || location == 'Not Selected') {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content:
                  Text('Please select your location before placing an order.')),
        );
        return;
      }

      final orderItems =
          provider.items.values.map((item) => item.toMap()).toList();

      final orderData = {
        'userId': user.uid,
        'userName': userName,
        'location': location,
        'total': provider.totalPrice,
        'paymentMethod': 'Cash on Delivery',
        'items': orderItems,
        'timestamp': FieldValue.serverTimestamp(),
      };

      // Save order to Firestore
      await FirebaseFirestore.instance.collection('orders').add(orderData);

      // Prepare order details message for WhatsApp
      String itemDetails = orderItems.map((item) {
        return '${item['itemName']} x${item['quantity']} = ${item['price'] * item['quantity']}';
      }).join('\n');

      String message = '''
Order Placed!
User: $userName
Phone: $userPhone
Location: $location
Total: ${provider.totalPrice}
Payment: Cash on Delivery

Items:
$itemDetails
''';

      // Send WhatsApp Message
      String phoneNumber =
          '+923015137281'; // Replace with real admin WhatsApp number
      String whatsappUrl =
          'https://wa.me/$phoneNumber?text=${Uri.encodeFull(message)}';
      if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
        await launchUrl(Uri.parse(whatsappUrl),
            mode: LaunchMode.externalApplication);
      }

      // Clear cart
      provider.clearCart();

      // Show success dialog
      if (mounted) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Order Placed'),
            content: const Text('Your order has been placed successfully!'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Error: ${e.toString()}'),
      ));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white70,
          elevation: 2,
          title: const Center(child: Text('Cart'),
          )),
      backgroundColor: Colors.white70,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: provider.items.isEmpty
                ? const Center(child: Text('Your cart is empty'))
                : ListView.builder(
                    itemCount: provider.items.length,
                    itemBuilder: (context, index) {
                      final cartItem = provider.items.values.toList()[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: CartcardWidget(
                          image: cartItem.image,
                          itemName: cartItem.itemName,
                          price: cartItem.price,
                          desc: cartItem.desc,
                          itemId: cartItem.id,
                          userId: provider.auth.currentUser!.uid,
                          quantity: cartItem.quantity,
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Total',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),
                ),
                Text(
                  '${provider.totalPrice.toString()}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: provider.items.isEmpty || isLoading
                    ? null
                    : () => _confirmAndPlaceOrder(provider),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'PLACE ORDER (Cash on Delivery)',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
