import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'home_Admin.dart';

class adminlogin extends StatefulWidget {
  const adminlogin({super.key});

  @override
  State<adminlogin> createState() => _adminloginState();
}

class _adminloginState extends State<adminlogin> {

  var email= "";
  var password = "";

  TextEditingController emailController = new TextEditingController();
  TextEditingController passwordController = new TextEditingController();

  final _formkey = GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height/1.8,
            color: Colors.grey,
          ),
          Container(
            margin: EdgeInsets.only(top: MediaQuery.of(context).size.height/2.1),
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(color: Colors.black,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.black,
                    Colors.black87,
                  ]),
            ),
            child:Text(""),
          ),
          Container(
            margin: EdgeInsets.only(top: 60.0, left: 30.0, right: 30.0),
            child: Column(
              children: [
                Text("Let's Start Admin", style: TextStyle(color: Colors.white, fontSize: 20),),
                SizedBox(height: 30),

                Material(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: EdgeInsets.only(left: 10, right: 10),
                    height: MediaQuery.of(context).size.height/2,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:Form(
                      key: _formkey,
                      child: Column(
                        children: [
                          SizedBox(height: 30),
                          Text("Login", style: TextStyle(color: Colors.blue, fontSize: 20),),
                          SizedBox(height: 20),
                          Container(
                            padding: EdgeInsets.only(left: 20.0, top: 5.0, bottom: 5.0),
                            margin: EdgeInsets.symmetric(horizontal: 20.0),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: TextFormField(
                              controller: emailController,
                              validator:(value){
                                if(value == null || value.isEmpty){
                                  return 'please enter email';
                                }else{
                                }
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Email",
                                hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          Container(
                            padding: EdgeInsets.only(left: 20.0, top: 5.0, bottom: 5.0),
                            margin: EdgeInsets.symmetric(horizontal: 20.0),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: TextFormField(
                              controller: passwordController,
                              validator: (value){
                                if(value == null || value.isEmpty){
                                  return 'please enter password';
                                }
                                else{
                                }
                              },
                              obscureText: true,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Password",
                                hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),

                          Container(
                              alignment: Alignment.topRight,
                              child: Text("Forgot Password?", style : TextStyle ( fontSize: 14, color: Colors.black))),
                          SizedBox(height: 20),
                          GestureDetector(
                            onTap: ()async{
                              if(_formkey.currentState!.validate()){
                                setState(() {
                                  email = emailController.text;
                                  password = passwordController.text;
                                });
                                LoginAdmin();
                              }
                            },
                            child: Container(
                              alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(vertical: 12.0),
                                margin: EdgeInsets.symmetric(horizontal: 20.0),
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text("Login", style : TextStyle ( fontSize: 14, color: Colors.white))),
                          ),
                        ],
                      ),
                    ),

                  ),

                ),

              ],
            ),
          ),
        ],
      ),
    );

  }
  LoginAdmin(){
  FirebaseFirestore.instance.collection("Admin").get().then((snapshot){
snapshot.docs.forEach((result){
  if(result.data()['id'] !=emailController.text.trim()){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Your id is not Correct", style: TextStyle(color: Colors.black, fontSize: 16),)));
  }
  else if(result.data()['password'] !=passwordController.text.trim()){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Your id is not Correct", style: TextStyle(color: Colors.black, fontSize: 16),)));
  }else{
    Route route = MaterialPageRoute(builder: (context) => homeAdmin());
    Navigator.pushReplacement(context, route);
  }
});
  });
  }
}
