import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/Models/CartItem.dart';
import 'package:foodorder/Provider/cartprovider.dart';
import 'package:provider/provider.dart';
import '../details.dart';

class FoodcardWidget extends StatelessWidget {
  final String image;
  final String itemName;
  final int price;
  final String desc;
  final String tag;

  FoodcardWidget({
    super.key,
    required this.image,
    required this.itemName,
    required this.price,
    required this.desc,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                Details(
                  image: image,
                  name: itemName,
                  price: price,
                  desc: desc,
                ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.25),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Hero(
                      tag: tag,
                      child: image.isNotEmpty
                          ? Image.network(
                        image,
                        height: 70.h,
                        width: 75.w,
                        fit: BoxFit.cover,
                        loadingBuilder:
                            (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const CircularProgressIndicator();
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image,
                              size: 80);
                        },
                      )
                          : const Icon(Icons.image_not_supported, size: 60),
                    ),
                  ),
                  Text(
                    itemName,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    height: 35,
                    child: Text(
                      desc,
                      style: TextStyle(
                          fontSize: 10.sp, color: Colors.grey[800]),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  Container(
                    height: 20,
                    alignment: Alignment.center,
                    child: Text(
                      '\$$price',
                      style: TextStyle(
                        color: Colors.deepOrange,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 1,
                right: 4,
                child: Consumer<CartProvider>(
                  builder: (context, cartProvider, child) {
                    bool isInCart = cartProvider.items.containsKey(itemName);
                    return GestureDetector(
                      onTap: () {
                        cartProvider.addToCartItem(
                          CartItem(
                            id: itemName,
                            // Use itemName as ID to avoid duplicates
                            itemName: itemName,
                            image: image,
                            desc: desc,
                            price: price,
                            quantity: 1,
                          ),
                          cartProvider.auth.currentUser!.uid,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: isInCart ? Colors.deepOrange : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: isInCart ? Icon(Icons.shopping_cart_outlined,
                          color: Colors.white70,):Icon(Icons.shopping_cart_outlined,
                          color: Colors.black87,),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
