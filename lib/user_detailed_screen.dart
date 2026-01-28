
import 'package:flutter/material.dart';

class UserDetailedScreen extends StatelessWidget {
  final String signupType;
  final String fullName;
  final String username;
  final String dob;
  final String gender;
  final String instagramUsername;
  final String youtubeChannelUsername;
  final String? email;


  const UserDetailedScreen({
  Key? key,
  required this.signupType,
  required this.fullName,
  required this.username,
  required this.dob,
  required this.gender,
  required this.instagramUsername,
  required this.youtubeChannelUsername,
  this.email, 
}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Details'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Signup Type: $signupType'),
            SizedBox(height: 8.0),
            Text('Full Name: $fullName'),
            SizedBox(height: 8.0),
            Text('Username: $username'),
            SizedBox(height: 8.0),
            Text('Date of Birth: $dob'),
            SizedBox(height: 8.0),
            Text('Gender: $gender'),
            SizedBox(height: 8.0),
            Text('Instagram Username: $instagramUsername'),
            SizedBox(height: 8.0),
            Text('YouTube Channel Username: $youtubeChannelUsername'),
            SizedBox(height: 8.0),
            Text('Email: $email'),
          ],
        ),
      ),
    );
  }
}
        