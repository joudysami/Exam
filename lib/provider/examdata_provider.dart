import 'package:exam_app/core/data/data.dart';
import 'package:exam_app/core/data/datamodel.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

class ExamdataProvider extends ChangeNotifier {
  Exams? usercurrentExam;

  Exams getselectedExam({required String examid}) {
    final alldataExam = examdatamodel.fromJson(jsonData);
    final userselectedExam = alldataExam.exams!.firstWhere(
      (exam) => exam.id == examid,
    );

    usercurrentExam = userselectedExam;
    notifyListeners();

    return userselectedExam;
  }

  Map<String, String> selectedAnswers = {};

  void selectAnswer({required String questionId, required String optionId}) {
    selectedAnswers[questionId] = optionId;

    notifyListeners();
  }

  String? getSelectedAnswer(String questionId) {
    return selectedAnswers[questionId];
  }

  Future<void> savedselectedasnwers() async {
    int correctAnswerscount = 0;
    for (var questionId in selectedAnswers.keys) {
      final question = usercurrentExam!.questions!.firstWhere(
        (question) => question.id == questionId,
      );
      final selextedoptin =question.options!.firstWhere(
        (option) => option.id == selectedAnswers[questionId],
      );
      if(selextedoptin.id==question.correctAnswer){
        correctAnswerscount++;
      }

    }
    final Resultexam ={
      "examId": usercurrentExam!.id,
      "title": usercurrentExam!.title,
      "correctAnswers": correctAnswerscount,
      "totalQuestions": usercurrentExam!.questions!.length,
    };
    try{
      final box = await Hive.openBox('exam_results');
      box.add(Resultexam);
      print("Selected answers saved successfully: $Resultexam");

 } catch(e){
  print("Error saving selected answers: $e");
 } 

  }

 Future<dynamic> getExamResults() async {
    try {
      final box = await Hive.openBox('exam_results');
   box.values.forEach((result) {
        print("Exam result: $result");
      });
   
    } catch (e) {
      print("Error retrieving exam results: $e");
      return [];
    }
  }
}
 
