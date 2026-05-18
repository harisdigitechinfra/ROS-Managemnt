import 'package:flutter/material.dart';
import 'package:flutter_application_2/resend.dart';
import 'package:flutter_application_2/signup.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      style: DrawerStyle.defaultStyle,

      menuScreen: const Signup(),

      mainScreen: const ResendCode(),

      borderRadius: 24.0,
      showShadow: true,

      angle: -12.0,

      drawerShadowsBackgroundColor: Colors.grey.shade300,

      slideWidth: MediaQuery.of(context).size.width * 0.65,

      openCurve: Curves.fastOutSlowIn,
      closeCurve: Curves.bounceIn,
    );
  }
}
