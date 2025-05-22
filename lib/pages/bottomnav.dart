import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodorder/pages/cartPage.dart';
import 'package:foodorder/pages/home.dart';
import 'package:foodorder/pages/profile.dart';
import 'package:foodorder/pages/history.dart';

import '../Admin/home_Admin.dart';

  class Bottomnav extends StatefulWidget {
    const Bottomnav({super.key});

    @override
    State<Bottomnav> createState() => _BottomnavState();

  }

class _BottomnavState extends State<Bottomnav>{




  int currentTabIndex = 0;

    late List<Widget> pages;
    late Widget currentPage;
    late Home home;
    late Cartpage order;
    late History history;
    late Profile profile;

    @override
  void initState() {
    home=const Home();
    order=const Cartpage();
    profile=const Profile();
    history=const History();
    pages = [home, order, history, profile];
    _checkIfAdmin();
    super.initState();
  }

  Future<void> _checkIfAdmin() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final isAdmin = (userDoc.data()?['isAdmin']) == true;
      if (isAdmin) {
        // Prevent admin from accessing user UI
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => homeAdmin()),
        );
      }
    }
  }

    @override
    Widget build(BuildContext context){
      return Scaffold(
        bottomNavigationBar: CurvedNavigationBar(
            height: 65,
            backgroundColor: Colors.transparent,
            color: const Color(0xFFFF4522),
            animationDuration: const Duration(milliseconds: 500),
            onTap : (int index){
          setState((){
                currentTabIndex = index;
              });
        },
            items:
        const [
          Icon(Icons.home_outlined, color: Colors.white),
          Icon(Icons.shopping_bag_outlined, color: Colors.white),
          Icon(Icons.history_toggle_off, color: Colors.white),
          Icon(Icons.person_outlined, color: Colors.white),

        ]),
          body: pages[currentTabIndex],
      );
    }
    }

