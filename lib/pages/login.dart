import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();


Future<void> signIN() async {
  try {
    final result = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    print("USER LOGGED IN: ${result.user?.email}");
  } catch (e) {
    print("ERROR: $e");
  }
}
  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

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

      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "welcome",
          style: TextStyle(fontFamily: "myfont", color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              // ignore: sort_child_properties_last
              child: TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  hintText: 'hanane',
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              width: 266,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.purple[100],
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: 266,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.purple[100],
              ),
              child: TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  hintText: 'Your Email',
                  prefixIcon: Icon(Icons.email),
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: GestureDetector(
                onTap: signIN,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 99, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('LOGIN', style: TextStyle(color: Colors.white)),
                ),
            ),
              
            ),
          ],
        ),
      ),
    );
  }
}
