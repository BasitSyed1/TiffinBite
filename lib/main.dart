import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/app/app.dart';
import 'package:foodorder/data/providers/cart_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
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

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const TiffinBiteApp(),
    ),
  );
}
