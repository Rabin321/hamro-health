import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hamrohealth/app/app_images.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';
import 'package:hamrohealth/app/widgets/customBottomNavBar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  static Future<String> _getAccessToken() async {
    return await _secureStorage.read(key: "token") ?? "";
  }

  @override
  void initState() {
    super.initState();

    _checkAccessToken();
  }

  Future<void> _checkAccessToken() async {
    final String accessToken = await _getAccessToken();
    if (!mounted) return;
    if (accessToken != null && accessToken.isNotEmpty) {
      log("It has accessToken from (splashscreen): $accessToken");

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const CustomBottomNavBar(),
        ),
      );
    } else {
      log("It has no accessToken from (splashscreen): $accessToken");

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const CustomBottomNavBar(),
        ),
      );
      // Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          AppImagePath.splash,
          height: 200.h,
        ),
      ),
    );
  }
}
