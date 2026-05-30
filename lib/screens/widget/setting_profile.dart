import 'package:flutter/material.dart';
class SettingProfile extends StatelessWidget {
  const SettingProfile({super.key, required this.icon, required this.title, required this.subtitle});
final IconData icon;
final String title;
final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Color.fromARGB(255, 218, 231, 253),
        child: Icon(
          icon, color: Color(0xff1C74E9))),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xff0F172A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xff64748B),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 18,
        color: Color(0xff94A3B8),
      ),  
      
      onTap: () {
        // Handle account settings tap
      },
    );
  }
}