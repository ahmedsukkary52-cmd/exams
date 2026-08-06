import 'package:exams/features/results/data/models/answer_model.dart';
import 'package:exams/features/results/data/models/exam_model.dart';
import 'package:exams/features/results/data/models/exam_result_model.dart';
import 'package:exams/features/results/data/models/question_model.dart';
import 'package:exams/features/results/data/models/subject_model.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';

abstract final class HiveRegistrar {
  static Future<void> registerAdapters() async {
    await Hive.initFlutter();

    Hive
      ..registerAdapter(ExamResultModelAdapter())
      ..registerAdapter(QuestionModelAdapter())
      ..registerAdapter(AnswerModelAdapter())
      ..registerAdapter(SubjectModelAdapter())
      ..registerAdapter(ExamModelAdapter());
  }
}
