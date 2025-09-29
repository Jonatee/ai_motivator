import 'dart:async';
import 'package:ai_motivator/data/notifiers.dart';
import 'package:ai_motivator/views/pages/welcome_page.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WelcomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkModeNotifier.value ? Colors.black : Colors.white,
      body: Center(
        child: Container(
          decoration: BoxDecoration(borderRadius:BorderRadius.circular(25.0) ),
          clipBehavior: Clip.hardEdge,
          child: Image.asset('assets/images/logoo.png', width: 120),
        ),
      ),
    );
  }
}
