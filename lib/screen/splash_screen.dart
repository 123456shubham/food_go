import 'package:flutter/material.dart';
import 'package:learn/screen/home.dart';
import 'package:learn/screen/shop_wise_category_screen.dart';
import 'login.dart';

import '../helper/pref_key.dart';
import '../helper/shared_pref_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    /// Animation setup
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();

    /// Check Login after delay
    Future.delayed(const Duration(seconds: 3), () {
      checkLogin();
    });
  }

  void checkLogin() {

    SharedPrefService prefs = SharedPrefService();

    bool isLogin = prefs.getBool(PrefKey.isLogin);

    if (isLogin) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePageShopWise()),
      );

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );

    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Image.asset(
            "assets/images/logo.png",
            width: 200,
          ),
        ),
      ),
    );
  }
}