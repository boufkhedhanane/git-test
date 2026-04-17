import 'package:flutter/material.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/login");
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.purple),
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 99, vertical: 20),
                ),
              ),
              child: Text('LOGIN', style: TextStyle(color: Colors.white)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/signup");
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.purple),
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 99, vertical: 20),
                ),
              ),
              child: Text('SIGNUP', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}



      // appBar: AppBar(backgroundColor: Colors.purple, title: Text("welcome")),
