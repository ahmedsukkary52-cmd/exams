import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/di/di.dart';
import '../../../../../core/routing/route_paths.dart';
import '../../../../../core/theme/image_app.dart';
import '../../../../../core/theme/theme_app.dart';
import '../../../../results/presentation/cubit/exam_result_cubit.dart';
import '../../../../results/presentation/cubit/exam_result_events.dart';
import '../../../../results/presentation/cubit/exam_result_state.dart';
import 'package:go_router/go_router.dart';

import '../../../../results/presentation/widgets/result_exam_card.dart';

class ResultsPage extends StatelessWidget {
  const ResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExamResultCubit>()..doEvent(const LoadHistoryEvent()),
      child: const _ResultsView(),
    );
  }
}

class _ResultsView extends StatelessWidget {
  const _ResultsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeApp.colors.whiteColor,
      appBar: AppBar(
        backgroundColor: ThemeApp.colors.whiteColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Results',
          style: ThemeApp.text.medium20black,
        ),
      ),
      body: BlocBuilder<ExamResultCubit, ExamResultState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state.history.isEmpty) {
            return Center(
              child: Text(
                'No Results Yet',
                style: ThemeApp.text.medium18black,
              ),
            );
          }


          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: state.history.length,
            separatorBuilder: (_, __) => SizedBox(height: 16.h),
            itemBuilder: (context, index) {
              final result = state.history[index];

              final exam = result.questions.first.exam;

              int correct = 0;

              for (final question in result.questions) {
                final selected = result.selectedAnswers[question.id] ?? <String>{};

                final correctAnswers = question.correct
                    .split(',')
                    .map((e) => e.trim())
                    .toSet();

                if (selected.length == correctAnswers.length &&
                    selected.containsAll(correctAnswers)) {
                  correct++;
                }
              }

              return Dismissible(
                key: ValueKey(result.attemptId),
                direction: DismissDirection.endToStart,

                background: Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                  ),
                ),

                confirmDismiss: (_) async {
                  await context
                      .read<ExamResultCubit>()
                      .doEvent(DeleteResultEvent(result.attemptId));

                  return true;
                },

                child: GestureDetector(
                  onTap: () {
                    context.push(
                      RoutePaths.answers,
                      extra: result,
                    );
                  },
                  child: ResultExamCard(
                    title: exam.title,
                    duration: exam.duration,
                    questionCount: exam.numberOfQuestions,
                    correctAnswers: correct,
                    image: ImageApp.profit,
                  ),
                ),
              );
              },
          );
        },
      ),
    );
  }
}