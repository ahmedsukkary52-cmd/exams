import 'package:injectable/injectable.dart';

import '../../../../core/usecases/use_case.dart';
import '../entities/exam_result_entity.dart';
import '../repositories/exam_result_repository.dart';

@lazySingleton
class GetExamResultsUseCase implements UseCase<List<ExamResultEntity>> {
  final ExamResultRepository _repository;

  const GetExamResultsUseCase(this._repository);

  @override
  Future<List<ExamResultEntity>> call() {
    return _repository.getExamResults();
  }
}