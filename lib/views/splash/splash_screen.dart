//import 'package:flutter/material.dart';
//import 'package:shared_preferences/shared_preferences.dart';
//import '../../core/theme/app_colors.dart';
//import '../home/home_screen.dart';
//import '../onboarding/onboarding_screen.dart';
//
//class SplashScreen extends StatefulWidget {
//  const SplashScreen({super.key});
//
//  @override
//  State<SplashScreen> createState() => _SplashScreenState();
//}
//
//class _SplashScreenState extends State<SplashScreen> {
//  @override
//  void initState() {
//    super.initState();
//    _navigateNext();
//  }
//
//  Future<void> _navigateNext() async {
//    await Future.delayed(const Duration(seconds: 2));
//    final prefs = await SharedPreferences.getInstance();
//    final seenOnboarding = prefs.getBool('seenOnboarding') ?? false;
//
//    if (!mounted) return;
//    Navigator.pushReplacement(
//      context,
//      MaterialPageRoute(
//        builder: (_) =>
//        seenOnboarding ? const HomeScreen() : const OnboardingScreen(),
//      ),
//    );
//  }
//
//  @override
//  Widget build(BuildContext context) {
//    return Scaffold(
//      body: Center(
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//            // تقدر تبدّل الـ Container ده بـ Image.asset('assets/images/logo.png', width: 120)
//            Container(
//              width: 112,
//              height: 112,
//              padding: const EdgeInsets.all(16),
//              decoration: BoxDecoration(
//                color: Colors.white,
//                borderRadius: BorderRadius.circular(28),
//                boxShadow: [
//                  BoxShadow(
//                    color: Colors.black.withValues(alpha: 0.06),
//                    blurRadius: 20,
//                    offset: const Offset(0, 8),
//                  ),
//                ],
//              ),
//              child: Image.asset(
//                'assets/images/logo.jpeg',
//                fit: BoxFit.contain,
//              ),
//            ),
//            const SizedBox(height: 16),
//            const Text(
//              'PulseNews',
//              style: TextStyle(
//                fontSize: 28,
//                fontWeight: FontWeight.bold,
//                color: AppColors.deepNavy,
//              ),
//            ),
//            const SizedBox(height: 8),
//            const Text(
//              'Your daily news, fast & clear',
//              style: TextStyle(fontSize: 14, color: Colors.blueGrey),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../home/home_screen.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(seconds: 2));
    final prefs = await SharedPreferences.getInstance();
    final done = prefs.getBool('onboarding_done') ?? false;
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => done ? const HomeScreen() : const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 16,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Image.asset('assets/images/logo.jpeg'),
            ),
            const SizedBox(height: 16),
            const Text(
              'PulseNews',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}