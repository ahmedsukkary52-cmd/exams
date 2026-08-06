import 'package:injectable/injectable.dart';

import '../../../../core/usecases/use_case_with_params.dart';
import '../entities/exam_result_entity.dart';
import '../repositories/exam_result_repository.dart';

@injectable
class SaveExamResultUseCase
    implements UseCaseWithParams<void, ExamResultEntity> {
  final ExamResultRepository _repository;

  const SaveExamResultUseCase(this._repository);

  @override
  Future<void> call(ExamResultEntity params) {
    return _repository.saveExamResult(params);
  }
}
