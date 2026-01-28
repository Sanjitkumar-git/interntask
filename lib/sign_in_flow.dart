import 'package:flutter/material.dart';
import 'package:signup_flow_app/google_sign_in.dart';
import 'manual_sign_in.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
@override
  Widget build(BuildContext context) {
     return Scaffold(
        appBar: AppBar(
          title: const Text('Sign In Your app'),
          backgroundColor: Colors.deepPurpleAccent, 
          foregroundColor: Colors.white ,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                child: Text('SignUpWIthGoogle'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GoogleSignInPage()),
                  );
                  
                },
              ),

                SizedBox(height: 20),
              ElevatedButton(
                child: Text('SignUpWithEmail'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ManualSignIn()),
                  );
                },
              ),
            ],
          ),
        ),
      );
  }
}