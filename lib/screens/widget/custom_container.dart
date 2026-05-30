import 'package:exam_app/provider/examdata_provider.dart';
import 'package:exam_app/routes/app_route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomContainer extends StatefulWidget {
  const CustomContainer({
    super.key,
    required this.image,
    required this.title,
    required this.time,
    required this.level,
    required this.text1,
    required this.date,
    required this.thumbnail,
    required this.totalquestions,
    required this.id,
    // required String many,
    // required String thumbnail,
    // required this.image,
    //required this.text1,
    // required this.time,
    //required this.many,
    //required this.date,
  });
  final String image;
  final String title;
  final String time;
  final String level;
  final String text1;
  final String totalquestions;
  final String thumbnail;
  final String id;

  final String date;

  @override
  State<CustomContainer> createState() => _CustomContainerState();
}

class _CustomContainerState extends State<CustomContainer> {
  late ExamdataProvider _examdataProvider;

  @override
  void initState() {
    super.initState();
    _examdataProvider = context.read<ExamdataProvider>();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: NetworkImage(widget.thumbnail),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            //SizedBox(height: 10,),
            Container(
              width: double.infinity,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_outlined,
                          size: 18,
                          color: Color(0xff64748B),
                        ),
                        SizedBox(width: 5),
                        Text(
                          widget.time,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff64748B),
                          ),
                        ),

                        SizedBox(width: 20),
                        Icon(
                          Icons.description_outlined,
                          size: 18,
                          color: Color(0xff64748B),
                        ),
                        SizedBox(width: 5),
                        Text(
                          widget.totalquestions,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff64748B),
                          ),
                        ),

                        SizedBox(width: 20),
                        Icon(
                          Icons.calendar_month_outlined,
                          size: 18,
                          color: Color(0xff64748B),
                        ),
                        SizedBox(width: 5),
                        Text(
                          widget.date,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff64748B),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            backgroundColor: Color.fromARGB(255, 205, 223, 245),
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            minimumSize: Size(20, 30),
                          ),
                          child: Text(
                            widget.level,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1C74E9),
                            ),
                          ),
                        ),
                        Spacer(),
                        //SizedBox(width:60),
                        ElevatedButton(
                          onPressed: () {
                            context.read<ExamdataProvider>().getselectedExam(
                              examid: widget.id,
                            );
                            Navigator.pushNamed(
                              context,
                              AppRouteNames.exam_screen,
                            );
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: Color.fromARGB(255, 52, 130, 224),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(
                            widget.text1,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
