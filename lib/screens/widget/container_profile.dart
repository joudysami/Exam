import 'package:flutter/material.dart';

class ContainerProfile extends StatelessWidget {
  const ContainerProfile({super.key, required this.title, required this.num1, required this.num2});
final String title;
final String num1;
final String num2;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 112,
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          color: Color.fromARGB(255, 238, 243, 248),
          border: Border.all(color: Color(0xffE2E8F0)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
                
              Align
              (
                alignment: Alignment.topLeft,
                child: Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Color(0xff94A3B8)),
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text
                    (num1,
                    style: TextStyle(fontSize:20, fontWeight: FontWeight.bold, color: Color(0xff0F172A)),
                  ),
                    SizedBox(width: 5),
                  Text(
                    num2,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xff16A34A)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}