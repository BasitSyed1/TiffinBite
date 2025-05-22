import 'package:flutter/material.dart';
import 'package:foodorder/Models/CartItem.dart';
import 'package:foodorder/Provider/cartprovider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../details.dart';

class CartcardWidget extends StatelessWidget {
  String image;
  String itemName;
  int price;
  String desc;
  int quantity;
  String itemId;
  String userId;

  CartcardWidget({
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
    bool isSelected = false;
    final cartProvider = Provider.of<CartProvider>(context);
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => Details(
                  image: image,
                  name: itemName,
                  price: price,
                  desc: desc,
                )));
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        child: Material(
          color: Color(0xFFF4F4F4),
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
                SizedBox(width: 10.w,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$itemName',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Container(
                      width: 90.w,
                      child: Text(
                        '$desc',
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
                    )
                  ],
                ),
                SizedBox(width: 20.w,),
                GestureDetector(
                  onTap: () {
                    cartProvider.decrement(
                      itemId,
                      userId,
                    );
                  },
                  child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10)),
                      child: Icon(Icons.remove, color: Colors.white,)),
                ),
                SizedBox(width: 10.w,),
                Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10)),
                    child: Text( cartProvider.items[itemId]!.quantity.toString(), style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),)),
                SizedBox(width: 10.w,),
                GestureDetector(
                  onTap: () {
                  cartProvider.increment(itemId, userId);
                  },
                  child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10)),
                      child: Icon(Icons.add, color: Colors.white,)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
