import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/theme_app.dart';
import '../../../exam/domain/entities/question_entity.dart';
import 'answer_review_card.dart';

class QuestionReviewCard extends StatelessWidget {
  const QuestionReviewCard({
    super.key,
    required this.index,
    required this.question,
    required this.selectedAnswers,
  });

  final int index;
  final QuestionEntity question;
  final Set<String> selectedAnswers;

  @override
  Widget build(BuildContext context) {
    final correctAnswers = question.correct
        .split(',')
        .map((e) => e.trim())
        .toSet();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Question ${index + 1}',
          style: ThemeApp.text.medium14gray,
        ),

        SizedBox(height: 6.h),

        Text(
          question.question,
          style: ThemeApp.text.semibold20black,
        ),

        SizedBox(height: 16.h),

        ...question.answers.map((answer) {

            final selected = selectedAnswers.contains(answer.key);

            final correct = correctAnswers.contains(answer.key);

            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: AnswerReviewCard(
                answer: answer,
                type: question.type,
                selected: selected,
                correct: correct,
              ),
            );
          },
        ),
      ],
    );
  }
}