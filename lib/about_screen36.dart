import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch: Colors.indigo,
      ),

      home: Scaffold(
        appBar: AppBar(
          title: Text("About"),
          centerTitle: true,
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                const SizedBox(height: 20),

                const CircleAvatar(
                  radius: 55,
                  child: Icon(Icons.flutter_dash, size: 50),
                ),

                const SizedBox(height: 20),

                const Text("Flutter Navigation App",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500
                ),
                ),

                const SizedBox(height: 8,),

                Text("Version 1.0.0",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                ),),

                const SizedBox(height: 30),

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
                  child: const Padding(padding: EdgeInsets.all(16),
                  child: Text(
                    "This application is developed using Flutter. "
                    "It demonstrated basic navigation between different screens "
                    "such as Splash, Login, Home, Profile, Settings and About. "
                    "This app is created for learning Flutter navigation concepts.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.5,
                    ),
                  ),),
                ),

                const SizedBox(height: 20),

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: const ListTile(
                    leading: Icon(
                      Icons.person,
                      color: Colors.indigo,
                    ),

                    title: Text("Developer"),

                    subtitle: Text("Sanjana Patel"),
                  ),
                ),

                const SizedBox(height: 12),

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const ListTile(
                    leading: Icon(
                      Icons.email,
                      color: Colors.indigo,
                    ),

                    title: Text("Email"),
                    subtitle: Text("sanjana9638@gmail.com"),
                  ),
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child:
                  ElevatedButton.icon(onPressed: (){
                    Navigator.pop(context);
                  },
                      label: Text("Back", style:
                        TextStyle(
                          fontSize: 16
                        ),),
                  icon: Icon(Icons.arrow_back),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                  ),),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}