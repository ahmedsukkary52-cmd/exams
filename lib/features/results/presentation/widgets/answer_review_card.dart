import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/enums/question_type.dart';
import '../../../../core/theme/theme_app.dart';
import '../../../exam/domain/entities/answer_entity.dart';

class AnswerReviewCard extends StatelessWidget {
  const AnswerReviewCard({
    super.key,
    required this.answer,
    required this.type,
    required this.selected,
    required this.correct
  });

  final AnswerEntity answer;
  final QuestionType type;
  final bool selected;
  final bool correct;

  @override
  Widget build(BuildContext context) {
    final bool wrongSelection = selected && !correct;

    final Color borderColor;
    final Color backgroundColor;
    final Color activeColor;

    if (correct) {
      borderColor = Colors.green;
      backgroundColor = Colors.green.shade50;
      activeColor = Colors.green;
    } else if (wrongSelection) {
      borderColor = Colors.red;
      backgroundColor = Colors.red.shade50;
      activeColor = Colors.red;
    } else {
      borderColor = const Color(0xFFE5E7EB);
      backgroundColor = const Color(0xFFF7F8FA);
      activeColor = const Color(0xFF1842A6);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeInOut,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 18.h,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: borderColor,
          width: (correct || wrongSelection) ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          _ReviewSelectionIndicator(
            type: type,
            active: selected || correct,
            color: activeColor,
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Text(
              answer.answer,
              style: ThemeApp.text.regular16black.copyWith(
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewSelectionIndicator extends StatelessWidget {
  const _ReviewSelectionIndicator({
    required this.type,
    required this.active,
    required this.color
  });

  final QuestionType type;
  final bool active;
  final Color color;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case QuestionType.single:
        return Container(
          width: 24.w,
          height: 24.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: active ? color : const Color(0xFFBFC4CC),
              width: 2,
            ),
          ),
          child: Center(
            child: Container(
              width: active ? 12.w : 0,
              height: active ? 12.w : 0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active ? color : Colors.transparent,
              ),
            ),
          ),
        );

      case QuestionType.multiple:
        return Container(
          width: 24.w,
          height: 24.w,
          decoration: BoxDecoration(
            color: active ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(6.r),
            border: Border.all(
              color: active ? color : const Color(0xFFBFC4CC),
              width: 2,
            ),
          ),
          child: active
              ? Icon(
            Icons.check,
            color: Colors.white,
            size: 16.sp,
          ) : null,
        );
    }
  }
}