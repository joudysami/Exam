import 'package:animate_do/animate_do.dart';
import 'package:exam_app/provider/appsetting_provider.dart';
import 'package:exam_app/routes/app_route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final AppsettingProvider _settingsprovider;
  @override
  void initState() {
    super.initState();
    _settingsprovider = context.read<AppsettingProvider>();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _settingsprovider.getOnBoardingstatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff1C74E9), Color(0xff1558B0)],
              //tileMode: TileMode.mirror,
              //begin: FractionalOffset.topLeft,
              //end: FractionalOffset.bottomCenter
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(),

                SizedBox(
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xff1558B0),
                    ),

                    child: BounceIn(
                      duration: Duration(seconds: 5),
                      onFinish: (dircetion) {
                        if (_settingsprovider.OnBoardingCompeleted) {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRouteNames.home_screen,
                          );
                        } else {
                          Navigator.pushNamed(
                            context,
                            AppRouteNames.onboarding_1_screen,
                          );
                        }
                      },

                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.school,
                          size: 130,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                Text(
                  "EduLearn",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Learning, simplified.",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 70.0,
                    vertical: 10,
                  ),
                  child: LinearProgressIndicator(
                    color: Colors.white,
                    backgroundColor: Colors.grey,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                SizedBox(height: 10),

                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Image.asset(
                      "assets/image/p3.png",
                      width: double.infinity,
                      height: 380,
                      fit: BoxFit.cover,
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            alignment: Alignment.topCenter,
                            child: Text(
                              "INITIALISING",
                              style: TextStyle(
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          ),

                          SizedBox(height: 300),

                          Text(
                            "Powered by EduLearn Global ",
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
