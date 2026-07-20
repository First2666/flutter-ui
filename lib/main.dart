import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'base/bottom_nav_bar.dart';
import 'theme/app_theme.dart';
import 'controllers/watchlist_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(WatchlistController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Standard iPhone X design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Setflix',
          theme: AppTheme.modernTheme,
          home: const BottomNavBar(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
