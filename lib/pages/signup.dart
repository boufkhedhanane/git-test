import 'package:flutter/material.dart';



class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        backgroundColor: Colors.purple,
        child: Icon(Icons.home),
      ),

      
      appBar: AppBar(backgroundColor: Colors.purple, title: Text("welcome")),


      body: Text("data"),
     

    );
  }
}