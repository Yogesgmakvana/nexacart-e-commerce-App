import 'package:flutter/material.dart';
import 'package:nexcart/screens/auth/signup_screen.dart';
import 'package:nexcart/screens/splash/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  
  @override
  Widget build(BuildContext context) {
   
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple,brightness: Brightness.light,),
        
      ),
     
      home:SplashScreen(),
    );
  }

  // addThemedata()async{
  //   SharedPreferences pref=await SharedPreferences.getInstance();
  //   await pref.setBool('theme', _themeData as bool);
  // }
}

