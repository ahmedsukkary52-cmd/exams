import 'package:exams/core/storage/storage_boxes.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import '../../features/results/data/models/exam_result_model.dart';

@module
abstract class HiveModule {
  @preResolve
  Future<Box<ExamResultModel>> examResultBox() async {
    return await Hive.openBox<ExamResultModel>(StorageBoxes.results);
  }
}
