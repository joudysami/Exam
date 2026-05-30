import 'package:exam_app/core/data/datamodel.dart';
import 'package:exam_app/provider/examdata_provider.dart';
import 'package:exam_app/screens/widget/custom_result.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResultExam extends StatefulWidget {
  const ResultExam({super.key});

  @override
  State<ResultExam> createState() => _ResultExamState();
}

class _ResultExamState extends State<ResultExam> {
  String selectedFilter = 'All';
  ExamdataProvider get provider => context.read<ExamdataProvider>();
  Exams? get exam => provider.usercurrentExam;

  @override
 Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF334155)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Exam History',
          style: TextStyle(
            color: Color(0xFF111827),
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF334155)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: Color(0xFF334155)),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FilterChipBar(
                chips: const ['All', 'Passed', 'Failed'],
                selected: selectedFilter,
                onSelected: (value) => setState(() => selectedFilter = value),
              ),
            ]
          ),
        ),
      ),);
 }
}