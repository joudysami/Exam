import 'package:exam_app/screens/widget/container_profile.dart';
import 'package:exam_app/screens/widget/setting_profile.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile ',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: Colors.black),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              //backgroundColor: Color(),
            ),
            Text(
              'Joudy sami',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
            Text(
              'Computer Science Student',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xff64748B),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calendar_today, color: Color(0xff1C74E9), size: 15),
                SizedBox(width: 5),
                Text(
                  'Joined January 2023',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff94A3B8),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                ContainerProfile(title: "Exams", num1: "42", num2: "+4"),
                SizedBox(width: 10),
                ContainerProfile(title: "AVG.", num1: "88%", num2: "+2%"),
                SizedBox(width: 10),
                ContainerProfile(title: "HOURS", num1: "156", num2: "+12"),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    "Learning Progress",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 150),
                  Text(
                    "View Details",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff3B82F6),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Account Settings",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xff0F172A),
              ),
            ),
            





            SizedBox(height: 20),

            SettingProfile(
              icon: Icons.person_2_outlined,
              title: " Personal Information",
              subtitle: "Name, email, and phone number",
            ),

            SettingProfile(
              icon: Icons.notifications_active_outlined,
              title: " Notifications",
              subtitle: "Alerts for exams and courses",
            ),
            SettingProfile(
              icon: Icons.security_outlined,
              title: "Security",
              subtitle: "Password and authentication",
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(0xffFEE2E2),
                child: Icon(Icons.logout_outlined, color: Color(0xffDC2626)),
              ),
              title: Text(
                "Logout",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffDC2626),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
