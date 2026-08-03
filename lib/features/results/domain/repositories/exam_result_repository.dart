import '../entities/exam_result_entity.dart';

abstract interface class ExamResultRepository {
  Future<void> saveExamResult(ExamResultEntity result);

  Future<List<ExamResultEntity>> getExamResults();

  Future<void> deleteExamResult(String attemptId);

  Future<void> clearHistory();
}