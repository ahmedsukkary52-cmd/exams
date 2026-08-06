import 'package:exams/core/storage/hive_type_ids.dart';
import 'package:hive_ce/hive.dart';

import 'answer_model.dart';
import 'exam_model.dart';
import 'subject_model.dart';

part 'question_model.g.dart';

@HiveType(typeId: HiveTypeIds.question)
class QuestionModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String question;

  @HiveField(2)
  final List<AnswerModel> answers;

  @HiveField(3)
  final String type;

  @HiveField(4)
  final String correct;

  @HiveField(5)
  final SubjectModel subject;

  @HiveField(6)
  final ExamModel exam;

  @HiveField(7)
  final DateTime createdAt;

  const QuestionModel({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.correct,
    required this.subject,
    required this.exam,
    required this.createdAt,
  });

  QuestionModel copyWith({
    String? id,
    String? question,
    List<AnswerModel>? answers,
    String? type,
    String? correct,
    SubjectModel? subject,
    ExamModel? exam,
    DateTime? createdAt,
  }) {
    return QuestionModel(
      id: id ?? this.id,
      question: question ?? this.question,
      answers: answers ?? this.answers,
      type: type ?? this.type,
      correct: correct ?? this.correct,
      subject: subject ?? this.subject,
      exam: exam ?? this.exam,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
