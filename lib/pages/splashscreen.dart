import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodorder/Admin/home_Admin.dart';
import 'package:foodorder/pages/utils/routes.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkUserLoggedIn();
  }

  Future<void> _checkUserLoggedIn() async {
    User? user = FirebaseAuth.instance.currentUser;

    await Future.delayed(Duration(seconds: 2)); // Splash delay

    if (user != null) {
      try {
        final userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

        if (!userDoc.exists) {
          print("User document doesn't exist.");
          Navigator.pushReplacementNamed(context, myRoutes.signInRoute);
          return;
        }

        final data = userDoc.data() as Map<String, dynamic>;
        final bool isAdmin = data['isAdmin'] == true;

        if (isAdmin) {
          // Prevent admin login from user app
          await FirebaseAuth.instance.signOut();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Admins are not allowed in the user app.')),
          );
          Navigator.pushReplacementNamed(context, myRoutes.signInRoute);
        } else {
          // Regular user
          Navigator.pushReplacementNamed(context, myRoutes.navBarRoute);
        }
      } catch (e) {
        print("Error checking user document: $e");
        Navigator.pushReplacementNamed(context, myRoutes.signInRoute);
      }
    } else {
      Navigator.pushReplacementNamed(context, myRoutes.signInRoute);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fastfood,
              size: 100,
              color: Colors.orange,
            ),
            SizedBox(height: 20),
            Text(
              'Tiffin Bite',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
                letterSpacing: 2,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Delicious Meals at Your Doorstep',
              style: TextStyle(
                fontSize: 16,
                color: Colors.orangeAccent,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 40),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.deepOrange),
            ),
          ],
        ),
      ),
    );
  }
}
