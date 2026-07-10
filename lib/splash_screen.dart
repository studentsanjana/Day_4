import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();

}

class _splash_screenState extends State<splash_screen> {
  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 5),
          () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) {
              return login_screen();
            },
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue,
        body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.flutter_dash, size: 80),
                Text("Flutter Navigation", style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w500,
                ),),

                SizedBox(height: 15),


                CircularProgressIndicator(
                  color: Colors.white,
                )
              ],
            ),
        ),
      ),
    );
  }
}
