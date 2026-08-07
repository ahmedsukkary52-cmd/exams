import 'package:equatable/equatable.dart';

import '../../../exam/domain/entities/question_entity.dart';

class ExamResultEntity extends Equatable {
  final String attemptId;
  final DateTime submittedAt;
  final List<QuestionEntity> questions;
  final Map<String, Set<String>> selectedAnswers;

  const ExamResultEntity({
    required this.attemptId,
    required this.submittedAt,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  List<Object> get props => [
    attemptId,
    submittedAt,
    questions,
    selectedAnswers,
  ];
}
