
import 'package:flutter/material.dart';

class HomeCategoriesItem extends StatelessWidget {
  
  final String categioreicons;  
  final String categioreName;
  final String categiorecolor;
  const HomeCategoriesItem({
    super.key,
    this.categioreName = "Name", 
    this.categioreicons="icons",
    this.categiorecolor = "#000000",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: Color(int.parse(categiorecolor.replaceFirst('#', '0xff'))),

            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(categioreicons,style: TextStyle(fontSize: 30),),
        ),
        Text(categioreName),
      ],
    );
  }
}
