import 'package:injectable/injectable.dart';

import '../../../../core/usecases/use_case.dart';
import '../repositories/exam_result_repository.dart';

@lazySingleton
class ClearExamHistoryUseCase implements UseCase<void> {
  final ExamResultRepository _repository;

  const ClearExamHistoryUseCase(this._repository);

  @override
  Future<void> call() {
    return _repository.clearHistory();
  }
}