import 'package:flutter/material.dart';
import 'package:signup_flow_app/user_detailed_screen.dart';

class ManualSignIn extends StatefulWidget {
  const ManualSignIn({Key? key}) : super(key: key);
 
  @override
  State<ManualSignIn> createState() => _ManualSignInState();
}
class _ManualSignInState extends State<ManualSignIn> {
  final _formKey = GlobalKey<FormState>();
  String FullName = '';
  String username = '';
  String dob = '';
  String Gender = '';
  String InstagramUsername = '';
  String YoutubeChannelUsername = '';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text('Manual Sign Up'),
      ),
      body:Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16.0),
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: 'Full Name'),
              onSaved: (value) => FullName = value ?? '',
            ),
            TextFormField(
              decoration: InputDecoration(labelText: 'Username'),
              validator: (value) => value!.length < 3 ? 'Username must be at least 3 characters' : null,
              onSaved: (value) => username = value!,
            ),
           TextFormField(
  decoration: const InputDecoration(
    labelText: 'Date of Birth (yyyy-mm-dd)',
  ),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Date of Birth is required';
    }

    try {
      // Convert string to DateTime
      final DateTime dob = DateTime.parse(value);
      final DateTime today = DateTime.now();

      // Calculate age
      int age = today.year - dob.year;

      if (today.month < dob.month ||
          (today.month == dob.month && today.day < dob.day)) {
        age--; // Birthday not reached yet this year
      }

      if (age < 13) {
        return 'You must be at least 13 years old';
      }
    } catch (e) {
      return 'Invalid date format (use yyyy-mm-dd)';
    }

    return null; // ✅ Valid
  },
  onSaved: (value) => dob = value!,
),

            TextFormField(
              decoration: InputDecoration(labelText:'Gender'),
              onSaved: (value) => Gender = value!,
            ),
            TextFormField(
              decoration: InputDecoration(labelText: 'Instagram Username'),
              onSaved: (value) => InstagramUsername = value!,
            ),
            TextFormField(
              decoration: InputDecoration(labelText: 'YouTube Channel Username'),
              onSaved: (value) => YoutubeChannelUsername = value!,
            ),
            SizedBox(height: 20),
             ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
               _formKey.currentState!.save(); // save all form fields

      Navigator.push(
        context,
        MaterialPageRoute(
         builder: (context) => UserDetailedScreen(
  signupType: "Manual",
  fullName: FullName,
  username: username,
  dob: dob,
  gender: Gender,
  instagramUsername: InstagramUsername,
  youtubeChannelUsername: YoutubeChannelUsername,
),

        ),
      );
    }
  },
  child: Text('Submit'),
),
          ],
        ),
      ),
      );
    }
  }
