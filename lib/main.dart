import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/Admin/add_food.dart';
import 'package:foodorder/Admin/admin_login.dart';
import 'package:foodorder/Admin/home_Admin.dart';
import 'package:foodorder/Admin/orders.dart';
import 'package:foodorder/Admin/uploaddata.dart';
import 'package:foodorder/Provider/cartprovider.dart';
import 'package:foodorder/pages/bottomnav.dart';
import 'package:foodorder/pages/elements/app_constant.dart';
import 'package:foodorder/pages/home.dart';
import 'package:foodorder/pages/login.dart';
import 'package:foodorder/pages/profile.dart';
import 'package:foodorder/pages/signup.dart';
import 'package:foodorder/pages/splashscreen.dart';
import 'package:foodorder/pages/utils/routes.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBcHQ62tQks7MFNpyzkDv7irBRxTjrVyvM",
      appId: "1:945856259397:android:3a938e8d81854971424a2c",
      messagingSenderId: "945856259397",
      projectId: "fooddelivery-d4156",
      storageBucket: "fooddelivery-d4156.appspot.com",
    ),
  );
  //await Firebase.initializeApp();
  runApp(MultiProvider(providers:[
    ChangeNotifierProvider(create: (_) => CartProvider())
  ],
  child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 690), // Adjust this based on your design
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child){
        return  MaterialApp(
          title: 'Food Order',
          initialRoute: '/',
          routes: {
            '/': (context) => SplashScreen(),
            myRoutes.navBarRoute : (context) => Bottomnav(),
            myRoutes.homeRoute : (context) => Home(),
            myRoutes.signInRoute : (context) => Login(),

            // Admin routes
            myRoutes.adminLogin : (context) => adminlogin(),
            myRoutes.adminHome : (context) => homeAdmin(),
            myRoutes.addFood : (context) => AddFood(),
            myRoutes.adminOrder : (context) => OrdersPage(),

          },
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
            useMaterial3: true,
          ),
          debugShowCheckedModeBanner: false,
        );
      },// Prevents split-screen issues
    );
  }
}
