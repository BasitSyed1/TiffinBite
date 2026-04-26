import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodorder/app/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkUserLoggedIn();
  }

  Future<void> _checkUserLoggedIn() async {
    User? user = FirebaseAuth.instance.currentUser;

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    if (user != null) {
      try {
        final userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        if (!mounted) return;

        if (!userDoc.exists) {
          debugPrint("User document doesn't exist.");
          Navigator.pushReplacementNamed(context, AppRoutes.signIn);
          return;
        }

        final data = userDoc.data() as Map<String, dynamic>;
        final bool isAdmin = data['isAdmin'] == true;

        if (isAdmin) {
          await FirebaseAuth.instance.signOut();
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Admins are not allowed in the user app.')),
          );
          Navigator.pushReplacementNamed(context, AppRoutes.signIn);
        } else {
          Navigator.pushReplacementNamed(context, AppRoutes.navBar);
        }
      } catch (e) {
        debugPrint("Error checking user document: $e");
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, AppRoutes.signIn);
      }
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.signIn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fastfood, size: 100, color: Colors.orange),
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
