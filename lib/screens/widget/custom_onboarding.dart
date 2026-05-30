import 'package:exam_app/provider/appsetting_provider.dart' show AppsettingProvider;
import 'package:exam_app/routes/app_route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomOnboarding extends StatelessWidget {
   CustomOnboarding({
    super.key,
    required this.text1,
    required this.image,
    required this.text2,
    required this.text3, 
 
   
     this.textcolor,
     
  });
  final String text1;
  final String image;
  final String text2;
  final String text3;
  
  final Color? textcolor;
  
  final PageController controller=PageController(initialPage: 0);


  @override
  Widget build(BuildContext context) {

    return Column(
      children: [
        Row(
          //mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Center(
              child: Text(
                text1,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Spacer(),
            TextButton(
              onPressed: () {     
                  context.read<AppsettingProvider>().compeleteOnBoarding();

                    Navigator.pushReplacementNamed(context, AppRouteNames.login_screen);
},
              child: Text(
                "Skip",
                style: TextStyle(color:textcolor ?? Colors.grey, fontSize: 16),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            width: 380,
            height: 255,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        SizedBox(height: 50),
        Text(
          text2,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 20),

        Center(
          child: Text(
            text3,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xff475569),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 30),

 
      // SizedBox(height: 60),
      ],
    );
  }
}
