import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/entities/exam_result_entity.dart';
import '../widgets/question_review_card.dart';

class AnswersPage extends StatelessWidget {
  const AnswersPage({
    super.key,
    required this.result
  });

  final ExamResultEntity result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Answers')),
      body: ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: result.questions.length,
        separatorBuilder: (_, __) => SizedBox(height: 20.h),
        itemBuilder: (_, index) {
          final question = result.questions[index];

          return QuestionReviewCard(
            index: index,
            question: question,
            selectedAnswers: result.selectedAnswers[question.id] ?? const {},
          );
        },
      ),
    );
  }
}