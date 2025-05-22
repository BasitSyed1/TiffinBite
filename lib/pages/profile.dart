import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodorder/pages/login.dart';
import 'package:foodorder/pages/terms_conditions_page.dart';
import 'package:url_launcher/url_launcher.dart';  // Add this package for opening URLs

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  late User? _user;
  late String _name;
  late String _email;

  // Fetch user data from Firestore
  Future<void> _fetchUserData() async {
    _user = FirebaseAuth.instance.currentUser;
    if (_user != null) {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(_user!.uid)
          .get();

      if (userDoc.exists) {
        _name = userDoc['name'] ?? "No Name";
        _email = userDoc['email'] ?? "No Email";
      } else {
        throw Exception("User document not found");
      }
    } else {
      throw Exception("No user is logged in");
    }
  }

  // Sign out function
  Future<void> _signOut() async {
    try {
      await FirebaseAuth.instance.signOut();

      if (!mounted) return; // Prevent calling Navigator after widget is disposed
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Login()),
      );
    } catch (e) {
      print("Error signing out: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error signing out: $e")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: FutureBuilder<void>(
        future: _fetchUserData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          return Column(
            children: [
              Stack(
                children: [
                  Container(
                    padding: EdgeInsets.only(top: 45.0, left: 20.0, right: 20.0),
                    height: MediaQuery.of(context).size.height / 4.3,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF4522),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.elliptical(
                            MediaQuery.of(context).size.width, 105.0),
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height / 6.5),
                      child: Material(
                        elevation: 10,
                        borderRadius: BorderRadius.circular(60),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: Icon(Icons.person_2_outlined, size: 80),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 70),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Profile',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 20),
              _buildProfileItem(Icons.person, "Name", _name),
              SizedBox(height: 20),
              _buildProfileItem(Icons.mail, "Email", _email),
              SizedBox(height: 20),
              _buildProfileItem(
                Icons.file_copy_outlined,
                "Terms and Conditions",
                "",
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => TermsAndConditionsPage()));
                },
              ),
              SizedBox(height: 20),
              _buildProfileItem(
                Icons.logout,
                "Sign Out",
                "",
                onTap: _signOut,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProfileItem(
      IconData icon,
      String label,
      String value, {
        VoidCallback? onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        child: Material(
          elevation: 2.0,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(icon),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.w700),
                    ),
                    if (value.isNotEmpty)
                      Text(
                        value,
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
