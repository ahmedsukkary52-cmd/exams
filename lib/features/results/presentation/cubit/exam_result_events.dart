import '../../domain/entities/exam_result_entity.dart';

sealed class ExamResultEvent {
  const ExamResultEvent();
}

class LoadHistoryEvent extends ExamResultEvent {
  const LoadHistoryEvent();
}

class SaveResultEvent extends ExamResultEvent {
  final ExamResultEntity result;

  const SaveResultEvent(this.result);
}

class DeleteResultEvent extends ExamResultEvent {
  final String attemptId;

  const DeleteResultEvent(this.attemptId);
}

class ClearHistoryEvent extends ExamResultEvent {
  const ClearHistoryEvent();
}