import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import '../models/exam_result_model.dart';
import 'exam_result_local_data_source.dart';

@LazySingleton(as: ExamResultLocalDataSource)
class HiveExamResultLocalDataSource implements ExamResultLocalDataSource {
  final Box<ExamResultModel> _box;

  const HiveExamResultLocalDataSource(this._box);

  @override
  Future<void> saveExamResult(ExamResultModel result) async {
    await _box.put(result.attemptId, result);
  }

  @override
  Future<List<ExamResultModel>> getExamResults() async {
    final results = _box.values.toList();

    results.sort((a, b) => b.submittedAt.compareTo(a.submittedAt));

    return results;
  }

  @override
  Future<void> deleteExamResult(String attemptId) async {
    await _box.delete(attemptId);
  }

  @override
  Future<void> clearHistory() async {
    await _box.clear();
  }
}