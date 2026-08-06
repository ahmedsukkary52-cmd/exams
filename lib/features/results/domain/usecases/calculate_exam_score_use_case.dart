import 'package:injectable/injectable.dart';

import '../entities/exam_result_entity.dart';

@injectable
class CalculateExamScoreUseCase {
  int call(ExamResultEntity result) {
    int correct = 0;

    for (final question in result.questions) {
      final selected = result.selectedAnswers[question.id] ?? <String>{};

      final correctAnswers = question.correct
          .split(',')
          .map((e) => e.trim())
          .toSet();

      if (selected.length == correctAnswers.length &&
          selected.containsAll(correctAnswers)) {
        correct++;
      }
    }

    return correct;
  }
}
