import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("My Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [

            CircleAvatar(
              radius: 55,
              child: Icon(
                Icons.person,
                size: 55,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Welcome to DnT RoadFlex",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            ListTile(
              leading: Icon(Icons.phone, color: Colors.white),
              title: Text(
                "Phone Number",
                style: TextStyle(color: Colors.white),
              ),
            ),

            ListTile(
              leading: Icon(Icons.email, color: Colors.white),
              title: Text(
                "Email Address",
                style: TextStyle(color: Colors.white),
              ),
            ),

            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text(
                "Logout",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}