import 'package:exams/core/storage/hive_type_ids.dart';
import 'package:hive_ce/hive.dart';

part 'answer_model.g.dart';

@HiveType(typeId: HiveTypeIds.answer)
class AnswerModel {
  @HiveField(0)
  final String answer;

  @HiveField(1)
  final String key;

  const AnswerModel({required this.answer, required this.key});

  AnswerModel copyWith({String? answer, String? key}) {
    return AnswerModel(answer: answer ?? this.answer, key: key ?? this.key);
  }
}
