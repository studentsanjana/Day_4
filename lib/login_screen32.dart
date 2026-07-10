import 'package:assignment4/HomeScreen33.dart';
import 'package:flutter/material.dart';

class login_screen32 extends StatefulWidget {
  const login_screen32({super.key});

  @override
  State<login_screen32> createState() => _login_screen32State();
}

class _login_screen32State extends State<login_screen32> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title : Text("Login"),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Padding(padding: EdgeInsets.all(20),
        child: Center(
          child: Container(
            width: 350,
            height: 450,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person, size: 100,),
                Text("Welcome Back", style:
                  TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Enter Email",
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email, color: Colors.indigo,),
                    border: OutlineInputBorder( borderRadius: BorderRadius.circular(20)),
                  ),
                ),

                const SizedBox(height: 20,),

                TextFormField(
                  controller: passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter Password",
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock, color: Colors.indigo,),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                ),

                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: (){
                    print("Email : ${emailController.text}");
                    print("Password : ${passController.text}");


                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
                        return HomeScreen33();
                      },));
                  }, child: Text('Login',
                  style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                  ),
                  ),
                ),

                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: (){
                    emailController.clear();
                    passController.clear();
                  },
                      child: const Text("Reset",
                        style: TextStyle(backgroundColor: Colors.indigo, color: Colors.white),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),),
        
        
      ),
    );
  }
}
