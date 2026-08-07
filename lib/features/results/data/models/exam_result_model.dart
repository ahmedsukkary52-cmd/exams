import 'package:exams/core/storage/hive_type_ids.dart';
import 'package:hive_ce/hive.dart';

import 'question_model.dart';

part 'exam_result_model.g.dart';

@HiveType(typeId: HiveTypeIds.examResult)
class ExamResultModel {
  @HiveField(0)
  final String attemptId;

  @HiveField(1)
  final List<QuestionModel> questions;

  @HiveField(2)
  final Map<String, List<String>> selectedAnswers;

  @HiveField(3)
  final DateTime submittedAt;

  const ExamResultModel({
    required this.attemptId,
    required this.questions,
    required this.selectedAnswers,
    required this.submittedAt,
  });

  ExamResultModel copyWith({
    String? attemptId,
    List<QuestionModel>? questions,
    Map<String, List<String>>? selectedAnswers,
    DateTime? submittedAt,
  }) {
    return ExamResultModel(
      attemptId: attemptId ?? this.attemptId,
      questions: questions ?? this.questions,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}
