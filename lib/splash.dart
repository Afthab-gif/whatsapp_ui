import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:whatsapp_ui/home.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 4),() {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home(),));
    },);
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 118, 151, 168),
      body: Center(
        child: Lottie.asset("assets/a.json"),
      ),
    );
  }
}
