import 'package:equatable/equatable.dart';
import 'package:exams/features/results/data/models/exam_result_item.dart';

import '../../domain/entities/exam_result_entity.dart';

class ExamResultState extends Equatable {
  final List<ExamResultItem> history;

  final bool isLoading;
  final bool isSaving;
  final bool isDeleting;
  final bool isClearing;
  final String? errorMessage;

  const ExamResultState({
    this.history = const [],
    this.isLoading = false,
    this.isSaving = false,
    this.isDeleting = false,
    this.isClearing = false,
    this.errorMessage,
  });

  ExamResultState copyWith({
    List<ExamResultItem>? history,
    bool? isLoading,
    bool? isSaving,
    bool? isDeleting,
    bool? isClearing,
    String? errorMessage,
  }) {
    return ExamResultState(
      history: history ?? this.history,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isDeleting: isDeleting ?? this.isDeleting,
      isClearing: isClearing ?? this.isClearing,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    history,
    isLoading,
    isSaving,
    isDeleting,
    isClearing,
    errorMessage,
  ];
}
