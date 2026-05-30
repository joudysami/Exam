import 'package:exam_app/core/data/datamodel.dart';
import 'package:exam_app/provider/examdata_provider.dart';
import 'package:exam_app/routes/app_route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:exam_app/screens/widget/question_option_card.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  ExamdataProvider get provider => context.read<ExamdataProvider>();
  Exams? get exam => provider.usercurrentExam;

  late final PageController _pageController;
  int currentQuestionIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (exam == null || exam!.questions == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          exam?.title ?? "Question",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text("Are you sure you want to exit?"),
                  content: const Text("Your progress will not be saved."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRouteNames.home_screen,
                          (route) => false,
                        );
                      },
                      child: const Text("Exit"),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: exam?.totalQuestions ?? 0,
              onPageChanged: (index) {
                setState(() {
                  currentQuestionIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x0D000000),
                              blurRadius: 18,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'PROGRESS',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  "Question ${index + 1}/${exam?.totalQuestions ?? 0}",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                                const Spacer(),
                                const Icon(
                                  Icons.timer,
                                  color: Color(0xFF1C74E9),
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  "12:45",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1C74E9),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            LinearProgressIndicator(
                              minHeight: 8,
                              value:
                                  (currentQuestionIndex + 1) /
                                  (exam?.totalQuestions ?? 1),
                              color: const Color(0xFF1C74E9),
                              backgroundColor: const Color(0xFFE5E7EB),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x0D000000),
                                    blurRadius: 18,
                                    offset: Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Text(
                                exam?.questions?[index].text ?? "Loading...",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  height: 1.4,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            Expanded(
                              child: ListView.builder(
                                itemCount:
                                    exam?.questions?[index].options?.length ??
                                    0,

                                itemBuilder: (context, optIndex) {
                                  final question = exam!.questions![index];

                                  final option = question.options![optIndex];

                                  final selectedOptionId = context
                                      .watch<ExamdataProvider>()
                                      .getSelectedAnswer(question.id!);

                                  final isSelected =
                                      selectedOptionId == option.id;

                                  return QuestionOptionCard(
                                    label: option.text ?? "",

                                    isSelected: isSelected,

                                    onTap: () {
                                      context
                                          .read<ExamdataProvider>()
                                          .selectAnswer(
                                            questionId: question.id!,
                                            optionId: option.id!,
                                          );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (currentQuestionIndex > 0) {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFFCBD5E1)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      "Previous",
                      style: TextStyle(color: Color(0xFF334155)),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final isLastQuestion =
                          currentQuestionIndex == (exam!.totalQuestions! - 1);

                      if (!isLastQuestion) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        provider.savedselectedasnwers();
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRouteNames.home_screen,
                          (route) => false,
                        );
                      }
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1C74E9),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),

                    child: Text(
                      currentQuestionIndex == (exam!.totalQuestions! - 1)
                          ? "Submit"
                          : "Next",

                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
