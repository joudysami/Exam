import 'package:exam_app/core/data/data.dart';
import 'package:exam_app/core/data/datamodel.dart';
import 'package:exam_app/routes/app_route_names.dart';
import 'package:exam_app/screens/widget/custom_container.dart';
import 'package:exam_app/screens/widget/custom_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:exam_app/provider/data_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  late final examdatamodel examdetails;
  @override
  void initState() {
    super.initState();
    examdetails = examdatamodel.fromJson(jsonData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromARGB(255, 216, 227, 247),
                      ),

                      child: IconButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRouteNames.profile_screen,
                          );
                        },
                        icon: Icon(
                          Icons.school_outlined,
                          size: 25,
                          color: const Color.fromARGB(255, 58, 117, 218),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "EduLearn",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 150),
                  Icon(Icons.search, size: 30, color: Color(0xff475569)),
                  SizedBox(width: 10),
                  Icon(
                    Icons.notifications_outlined,
                    size: 30,
                    color: Color(0xff475569),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(width: 10),

                  Text(
                    "Welcome back, ${context.read<DataProvider>().name}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 110),
                  CircleAvatar(
                    backgroundImage: AssetImage("assets/image/e1.jpg"),
                    radius: 20,
                  ),
                ],
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  borderOnForeground: true,
                  elevation: 10,

                  color: Color(0xff1C74E9),
                  child: Center(
                    child: SizedBox(
                      width: 400,
                      height: 160,

                      child: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 10),
                              Text(
                                "Daily Progress",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: Color.fromARGB(255, 255, 255, 234),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                examdetails.user!.dailyProgress!.message!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24,
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),

                              Text(
                                examdetails.user!.dailyProgress!.detail!,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 5),

                              //   Text("You've completed 75% of your weekly goals.",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18,color: Colors.white,)),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                child: LinearProgressIndicator(
                                  color: Colors.white,
                                  backgroundColor: Colors.grey,
                                  borderRadius: BorderRadius.circular(10),
                                  value:
                                      examdetails
                                          .user!
                                          .dailyProgress!
                                          .percentage! /
                                      100,
                                  minHeight: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      "Categories",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff0F172A),
                      ),
                    ),
                    SizedBox(width: 220),
                    TextButton(
                      onPressed: () {
                        var examdetails = examdatamodel.fromJson(jsonData);
                      },
                      child: Text(
                        "View All",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 3),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    HomeCategoriesItem(
                      categioreName: examdetails.categories![0].name!,
                      categioreicons: examdetails.categories?[0].icon ?? "",
                      categiorecolor: "#F3F4F4",
                    ),
                    SizedBox(width: 10),
                    HomeCategoriesItem(
                      categioreName: examdetails.categories![1].name!,
                      categioreicons: examdetails.categories![1].icon!,
                      categiorecolor: "#CFECF3",
                    ),
                    SizedBox(width: 10),
                    HomeCategoriesItem(
                      categioreName: examdetails.categories![2].name!,
                      categioreicons: examdetails.categories![2].icon!,
                      categiorecolor: "#FBE8CE",
                    ),
                    SizedBox(width: 10),
                    HomeCategoriesItem(
                      categioreName: examdetails.categories![3].name!,
                      categioreicons: examdetails.categories![3].icon!,
                      categiorecolor: "#BDA6CE",
                    ),
                    SizedBox(width: 10),
                    HomeCategoriesItem(
                      categioreName: examdetails.categories![4].name!,
                      categioreicons: examdetails.categories![4].icon!,
                      categiorecolor: "#6E1A37",
                    ),
                    SizedBox(width: 10),
                    HomeCategoriesItem(
                      categioreName: examdetails.categories![5].name!,
                      categioreicons: examdetails.categories![5].icon!,
                      categiorecolor: "#F3F4F4",
                    ),
                    SizedBox(width: 10),
                  ],
                ),
              ),
              SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      "Upcoming Exams",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 160),
                    TextButton(
                      onPressed: () {
                        var examdetails = examdatamodel.fromJson(jsonData);
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Color(0xffE0E7FF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "View All",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              ListView.builder(
                itemCount: 5,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return CustomContainer(
                    title: examdetails.exams![index].title ?? "",
                    date: examdetails.exams![index].dueDate ?? "",
                    thumbnail: examdetails.exams![index].thumbnail ?? "",
                    id: examdetails.exams![index].id ?? "",

                    level: examdetails.exams![index].level ?? "",
                    //questions: examdetails.exams![index].questions.toString()??"",
                    image: examdetails.exams![index].thumbnail ?? "",
                    text1: examdetails.exams![index].title ?? "",
                    time: examdetails.exams![index].duration.toString() ?? "",
                    totalquestions:
                        examdetails.exams![index].totalQuestions.toString() ??
                        "",
                    //many: examdetails.exams![index].questions.toString()??"",
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
          if (index == 1) {
            Navigator.pushNamed(context, AppRouteNames.exam_screen);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRouteNames.result_screen);
          } else if (index == 3) {
            Navigator.pushNamed(context, AppRouteNames.profile_screen);
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1C74E9),
        unselectedItemColor: Colors.grey,

        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 30),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined, size: 30),
            label: "Exams",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_edu, size: 30),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 30),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}



//  bottomNavigationBar: GestureDetector(
//          child: BottomNavigationBar(
//           items: [
//             BottomNavigationBarItem(icon: Icon(Icons.home_outlined), ),
           
//           ],
//                ),
//        ),