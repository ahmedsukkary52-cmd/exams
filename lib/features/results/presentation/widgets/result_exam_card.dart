import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/theme_app.dart';

class ResultExamCard extends StatelessWidget {
  final String title;
  final int duration;
  final int questionCount;
  final int correctAnswers;
  final String image;
  final VoidCallback? onTap;

  const ResultExamCard({
    super.key,
    required this.title,
    required this.duration,
    required this.questionCount,
    required this.correctAnswers,
    required this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: ThemeApp.colors.whiteColor,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2A2929).withValues(alpha: .15),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              image,
              width: 60.w,
              height: 60.w,
              fit: BoxFit.contain,
            ),

            SizedBox(width: 16.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(title,
                          style: ThemeApp.text.medium18black,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text('$duration Minutes',
                        style: ThemeApp.text.regular16black,
                      ),
                    ],
                  ),

                  SizedBox(height: 6.h),

                  Text('$questionCount Question',
                    style: ThemeApp.text.regular14gray,
                  ),

                  SizedBox(height: 12.h),

                  Text('$correctAnswers corrected answers',
                    style: ThemeApp.text.semibold12blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}