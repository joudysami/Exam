import 'package:exam_app/provider/appsetting_provider.dart';
import 'package:exam_app/routes/app_route_names.dart';
import 'package:exam_app/screens/widget/custom_onboarding.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding1Screen extends StatefulWidget {
  const Onboarding1Screen({super.key});

  @override
  State<Onboarding1Screen> createState() => _Onboarding1ScreenState();
}

class _Onboarding1ScreenState extends State<Onboarding1Screen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                children: [
                  CustomOnboarding(
                    text1: "Onboarding",
                    image: "assets/image/p2.jpeg",
                    text2: "Learn Your Way",
                    text3: "Get personalized study paths and resources tailored to your unique learning style.",
                    textcolor: Color(0xff1C74E9),
                  ),
                  CustomOnboarding(
                    text1: "Collaboration",
                    image: "assets/image/p1.jpeg",
                    text2: "Study with Peers",
                    text3: "Join study groups and collaborate with fellow students across the globe.",
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            SmoothPageIndicator(
              controller: controller,
              count: 2,
              effect: ExpandingDotsEffect(
                activeDotColor: Color(0xff1C74E9),
                dotColor: Colors.grey,
                dotHeight: 10,
                dotWidth: 10,
              ),
            ),

            SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: ElevatedButton(
                onPressed: () async {
                  await context
                      .read<AppsettingProvider>()
                      .compeleteOnBoarding();

                  if (currentIndex == 1) {
                   await  context.read<AppsettingProvider>().compeleteOnBoarding();
                    Navigator.pushNamed(context, AppRouteNames.login_screen);
                  } else {
                    controller.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                    );
                  }
                },
                style: TextButton.styleFrom(
                  backgroundColor: Color(0xff1C74E9),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      currentIndex == 1 ? "Get Started" : "Next",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Step ${currentIndex + 1} of 2",
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),

            SizedBox(height: 150),
          ],
        ),
      ),
    );
  }
}
