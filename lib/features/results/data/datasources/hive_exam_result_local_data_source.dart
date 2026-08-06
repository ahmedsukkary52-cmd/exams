import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import '../models/exam_result_model.dart';
import 'exam_result_local_data_source.dart';

@Injectable(as: ExamResultLocalDataSource)
class HiveExamResultLocalDataSource implements ExamResultLocalDataSource {
  final Box<ExamResultModel> _box;

  const HiveExamResultLocalDataSource(this._box);

  @override
  Future<void> saveExamResult(ExamResultModel result) async {
    try {
      await _box.put(result.attemptId, result);
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<ExamResultModel>> getExamResults() async {
    try {
      final results = _box.values.toList();

      results.sort((a, b) => b.submittedAt.compareTo(a.submittedAt));

      return results;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> deleteExamResult(String attemptId) async {
    try {
      await _box.delete(attemptId);
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> clearHistory() async {
    try {
      await _box.clear();
    } catch (_) {
      rethrow;
    }
  }
}
