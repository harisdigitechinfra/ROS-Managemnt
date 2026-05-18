import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_2/onboarding.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Boarding()),
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E9B5),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Image.asset('assets/vector1.png', color: Colors.grey),
            ),
            Center(child: Image.asset('assets/logo.png')),
            Align(
              alignment: AlignmentGeometry.bottomLeft,
              child: Image.asset('assets/vector.png', color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
