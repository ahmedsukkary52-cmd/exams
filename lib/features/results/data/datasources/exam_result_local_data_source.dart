import '../models/exam_result_model.dart';

abstract interface class ExamResultLocalDataSource {
  Future<void> saveExamResult(ExamResultModel result);

  Future<List<ExamResultModel>> getExamResults();

  Future<void> deleteExamResult(String attemptId);

  Future<void> clearHistory();
}