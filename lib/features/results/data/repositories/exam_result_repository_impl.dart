import 'package:injectable/injectable.dart';
import '../../domain/entities/exam_result_entity.dart';
import '../../domain/repositories/exam_result_repository.dart';
import '../datasources/exam_result_local_data_source.dart';
import '../mapper/exam_result_mapper.dart';

@LazySingleton(as: ExamResultRepository)
class ExamResultRepositoryImpl implements ExamResultRepository {
  final ExamResultLocalDataSource _localDataSource;

  const ExamResultRepositoryImpl(this._localDataSource);

  @override
  Future<void> saveExamResult(ExamResultEntity result) async {
    await _localDataSource.saveExamResult(result.toModel());
  }

  @override
  Future<List<ExamResultEntity>> getExamResults() async {
    final models = await _localDataSource.getExamResults();

    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> deleteExamResult(String attemptId) async {
    await _localDataSource.deleteExamResult(attemptId,);
  }

  @override
  Future<void> clearHistory() async {
    await _localDataSource.clearHistory();
  }
}