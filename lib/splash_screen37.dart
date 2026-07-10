import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen32.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3),
      () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login_screen32(),)
      );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.indigo,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                child: Icon(
                  Icons.flutter_dash, size: 60,
                  color: Colors.indigo,
                ),
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 20,),
              Text("Flutter Navigation App", style:
                TextStyle(fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Colors.white),
              ),
              SizedBox(height: 15),
              Text("Welcome", style: TextStyle(
                color: Colors.white,
              ),
              ),
              SizedBox(height: 20,),
              CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
