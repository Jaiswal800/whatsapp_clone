
import 'package:flu_project/screen/onboarding/onboardingscreen.dart';
import 'package:flu_project/screen/widgets/uihelper.dart';
import 'package:flutter/material.dart';
import 'dart:async' show Timer;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboardingscreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/whatsapp 1.png"),
            SizedBox(height: 20),
            Uihelper.Customtext(
              text: "WhatsApp",
              height: 20,
              fontweight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
