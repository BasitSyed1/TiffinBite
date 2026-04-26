import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/data/providers/cart_provider.dart';
import 'package:foodorder/features/menu/details_page.dart';
import 'package:provider/provider.dart';

class CartCardWidget extends StatelessWidget {
  final String image;
  final String itemName;
  final int price;
  final String desc;
  final int quantity;
  final String itemId;
  final String userId;

  const CartCardWidget({
    super.key,
    required this.image,
    required this.itemName,
    required this.price,
    required this.desc,
    required this.quantity,
    required this.itemId,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsPage(
              image: image,
              name: itemName,
              price: price,
              desc: desc,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        child: Material(
          color: const Color(0xFFF4F4F4),
          elevation: 5,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            margin: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    image,
                    height: 80.h,
                    width: 80.w,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      itemName,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      width: 90.w,
                      child: Text(
                        desc,
                        style: TextStyle(fontSize: 10.sp),
                        overflow: TextOverflow.visible,
                        maxLines: 2,
                      ),
                    ),
                    Text(
                      price.toString(),
                      style: TextStyle(
                        color: Colors.deepOrange,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20.w),
                GestureDetector(
                  onTap: () {
                    cartProvider.decrement(itemId, userId);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.remove, color: Colors.white),
                  ),
                ),
                SizedBox(width: 10.w),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    cartProvider.items[itemId]!.quantity.toString(),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () {
                    cartProvider.increment(itemId, userId);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
