import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:nexcart/screens/home/home_screen.dart';

class ConfirmSplash extends StatefulWidget {
  const ConfirmSplash({super.key});

  @override
  State<ConfirmSplash> createState() => _ConfirmSplashState();
}

class _ConfirmSplashState extends State<ConfirmSplash> {

  @override
  void initState() {
    super.initState();

    /// 🔥 Auto redirect after 3 sec
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center( // ✅ important
        child: Lottie.asset(
          'assets/succsess.json', // ⚠️ spelling fix
          height: 200,
          repeat: false,
        ),
      ),
    );
  }
}