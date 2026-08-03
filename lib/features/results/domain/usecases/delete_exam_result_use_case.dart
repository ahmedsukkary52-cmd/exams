import 'package:injectable/injectable.dart';

import '../../../../core/usecases/use_case_with_params.dart';
import '../repositories/exam_result_repository.dart';

@lazySingleton
class DeleteExamResultUseCase implements UseCaseWithParams<void, String> {
  final ExamResultRepository _repository;

  const DeleteExamResultUseCase(this._repository);

  @override
  Future<void> call(String params) {
    return _repository.deleteExamResult(params);
  }
}