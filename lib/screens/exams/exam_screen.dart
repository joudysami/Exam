import 'package:exam_app/core/data/datamodel.dart';
import 'package:exam_app/provider/examdata_provider.dart';
import 'package:exam_app/routes/app_route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Exam extends StatefulWidget {
  const Exam({super.key});

  @override
  State<Exam> createState() => _ExamState();
}

class _ExamState extends State<Exam> {
  // late ExamdataProvider _examdataProvider;

  ExamdataProvider get provider => context.read<ExamdataProvider>();
  Exams? get exam => provider.usercurrentExam;

  @override
  void initState() {
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((_) async{
     await provider.getExamResults();
    });
  }
  @override
  Widget build(BuildContext context) {
    if (exam == null) {
      return const Scaffold(
        body: Center(
          child: Text(
            "No Exam Selected",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            "Exam Details",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
        ),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Align(
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Color.fromARGB(255, 228, 237, 255),
                  child: Icon(
                    Icons.menu_book,
                    color: Color(0xff1C74E9),
                    size: 50,
                  ),
                ),
                Text(
                  exam!.title!,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                Text(
                  exam!.course!,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color.fromARGB(255, 148, 145, 145),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 80.0,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          minimumSize: Size(95, 24),
                          backgroundColor: Color.fromARGB(255, 228, 237, 255),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: Text(
                          "CERTIFIED",
                          style: TextStyle(
                            color: Color(0xff1C74E9),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          minimumSize: Size(95, 24),
                          backgroundColor: Color(0xffD1FAE5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: Text(
                          exam!.status!,
                          style: TextStyle(
                            color: Color(0xff047857),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 360,
                 // height: 350,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 241, 241, 241),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text(
                            "Instructions",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            exam!.instructions!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Color.fromARGB(255, 10, 10, 10),
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Icon(
                                  Icons.access_time,
                                  color: Color(0xff1C74E9),
                                  size: 30,
                                ),
                              ),
                              SizedBox(width: 15),
                              Column(
                                children: [
                                  Text(
                                    "DURATION",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff64748B),
                                    ),
                                  ),
                                  Text(
                                    exam!.duration!.toString() + " Minutes",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromARGB(255, 10, 10, 10),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Icon(
                                  Icons.question_answer_outlined,
                                  color: Color(0xff1C74E9),
                                  size: 30,
                                ),
                              ),
                              SizedBox(width: 15),
                              Column(
                                children: [
                                  Text(
                                    "QUESTION",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff64748B),
                                    ),
                                  ),
                                  Text(
                                    exam!.totalQuestions!.toString()+" Questions",

                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromARGB(255, 10, 10, 10),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Icon(
                                  Icons.check_circle_outline,
                                  color: Color(0xff1C74E9),
                                  size: 30,
                                ),
                              ),
                              SizedBox(width: 15),
                              Column(
                                children: [
                                  Text(
                                    "PASSING SCORE",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff64748B),
                                    ),
                                  ),
                                  Text(
                                    exam!.passingScore!.toString()+"%",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromARGB(255, 10, 10, 10),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 360,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 251, 245, 221),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Color(0xffD97706),
                            size: 20,
                          ),

                          Expanded(
                            child: Text(
                              exam!.warning!,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff92400E),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
                    final examprovider=context.read<ExamdataProvider>();
                    examprovider.getselectedExam(examid: exam!.id!);
                    Navigator.pushNamed(context, AppRouteNames.question_screen,arguments: examprovider);
                  },

                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xff1C74E9),
                    minimumSize: Size(50, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Text(
                          "START EXAM",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "By starting,you agree to the Academic Integrity Policy.",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}
// child: Center(
//             child: Icon(Icons.book_online_outlined,color:Color(0xff1C74E9),size: 50,),
//           ),