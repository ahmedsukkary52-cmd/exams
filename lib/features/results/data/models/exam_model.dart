import 'package:exams/core/storage/hive_type_ids.dart';
import 'package:hive_ce/hive.dart';

part 'exam_model.g.dart';

@HiveType(typeId: HiveTypeIds.exam)
class ExamModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final int duration;

  @HiveField(3)
  final String subjectId;

  @HiveField(4)
  final int numberOfQuestions;

  @HiveField(5)
  final bool active;

  @HiveField(6)
  final DateTime createdAt;

  const ExamModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.subjectId,
    required this.numberOfQuestions,
    required this.active,
    required this.createdAt,
  });

  ExamModel copyWith({
    String? id,
    String? title,
    int? duration,
    String? subjectId,
    int? numberOfQuestions,
    bool? active,
    DateTime? createdAt,
  }) {
    return ExamModel(
      id: id ?? this.id,
      title: title ?? this.title,
      duration: duration ?? this.duration,
      subjectId: subjectId ?? this.subjectId,
      numberOfQuestions: numberOfQuestions ?? this.numberOfQuestions,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
