import 'package:exams/features/results/data/models/exam_result_item.dart';
import 'package:exams/features/results/domain/usecases/calculate_exam_score_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/clear_exam_history_use_case.dart';
import '../../domain/usecases/delete_exam_result_use_case.dart';
import '../../domain/usecases/get_exam_results_use_case.dart';
import '../../domain/usecases/save_exam_result_use_case.dart';
import 'exam_result_events.dart';
import 'exam_result_state.dart';

@injectable
class ExamResultCubit extends Cubit<ExamResultState> {
  final SaveExamResultUseCase _saveExamResultUseCase;
  final GetExamResultsUseCase _getExamResultsUseCase;
  final DeleteExamResultUseCase _deleteExamResultUseCase;
  final ClearExamHistoryUseCase _clearExamHistoryUseCase;
  final CalculateExamScoreUseCase _calculateExamScoreUseCase;

  ExamResultCubit(
    this._saveExamResultUseCase,
    this._getExamResultsUseCase,
    this._deleteExamResultUseCase,
    this._clearExamHistoryUseCase,
    this._calculateExamScoreUseCase,
  ) : super(const ExamResultState());

  Future<void> doEvent(ExamResultEvent event) async {
    switch (event) {
      case LoadHistoryEvent():
        await _loadHistory();
        break;

      case SaveResultEvent():
        await _saveResult(event);
        break;

      case DeleteResultEvent():
        await _deleteResult(event);
        break;

      case ClearHistoryEvent():
        await _clearHistory();
        break;
    }
  }

  Future<void> _loadHistory() async {
    emit(state.copyWith(isLoading: true));

    final results = await _getExamResultsUseCase();

    final history = results
        .map(
          (result) => ExamResultItem(
            result: result,
            correctAnswers: _calculateExamScoreUseCase(result),
          ),
        )
        .toList();

    emit(state.copyWith(history: history, isLoading: false));
  }

  Future<void> _saveResult(SaveResultEvent event) async {
    emit(state.copyWith(isSaving: true));

    await _saveExamResultUseCase(event.result);

    final results = await _getExamResultsUseCase();

    final history = results
        .map(
          (result) => ExamResultItem(
            result: result,
            correctAnswers: _calculateExamScoreUseCase(result),
          ),
        )
        .toList();

    emit(state.copyWith(history: history, isSaving: false));
  }

  Future<void> _deleteResult(DeleteResultEvent event) async {
    emit(state.copyWith(isDeleting: true));

    await _deleteExamResultUseCase(event.attemptId);

    final results = await _getExamResultsUseCase();

    final history = results
        .map(
          (result) => ExamResultItem(
            result: result,
            correctAnswers: _calculateExamScoreUseCase(result),
          ),
        )
        .toList();

    emit(state.copyWith(history: history, isDeleting: false));
  }

  Future<void> _clearHistory() async {
    emit(state.copyWith(isClearing: true));

    await _clearExamHistoryUseCase();

    emit(state.copyWith(history: const [], isClearing: false));
  }
}
