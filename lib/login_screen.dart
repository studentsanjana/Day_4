import 'package:flutter/material.dart';

class login_screen extends StatelessWidget
{
  const login_screen({super.key});

  @override
  Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: Text('Login',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),),
            backgroundColor: Colors.indigo,
            centerTitle: true,
          ),
          body: Center(
            child: Text("Welcome To Login Screen", style: TextStyle(fontWeight: FontWeight.w500,
            fontSize: 25,
            color: Colors.indigo),),
          ),
        ),
      );
  }
}