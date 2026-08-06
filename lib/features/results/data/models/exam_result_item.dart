import '../../domain/entities/exam_result_entity.dart';

class ExamResultItem {
  final ExamResultEntity result;
  final int correctAnswers;

  const ExamResultItem({required this.result, required this.correctAnswers});
}
