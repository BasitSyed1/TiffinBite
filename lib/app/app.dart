import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foodorder/app/routes/app_routes.dart';
import 'package:foodorder/app/theme/app_theme.dart';

class TiffinBiteApp extends StatelessWidget {
  const TiffinBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Tiffin Bite',
          initialRoute: AppRoutes.splash,
          routes: AppRoutes.routes,
          theme: AppTheme.light,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
