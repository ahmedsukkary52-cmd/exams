import 'package:exams/core/storage/local_storage.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:injectable/injectable.dart';

import 'storage_boxes.dart';

@LazySingleton(as: LocalStorage)
class HiveStorage implements LocalStorage {
  @override
  Future<void> clear({required String box}) async {
    await Hive.box(box).clear();
  }

  @override
  bool containsKey({required String box, required String key}) {
    return Hive.box(box).containsKey(key);
  }

  @override
  Future<void> delete({required String box, required String key}) async {
    await Hive.box(box).delete(key);
  }

  @override
  Future<void> init() async {
    await Hive.initFlutter();
    
    await Hive.openBox(StorageBoxes.results);
  }

  @override
  T? read<T>({required String box, required String key}) {
    final hiveBox = Hive.box(box);
    return hiveBox.get(key) as T?;
  }

  @override
  Future<void> write<T>({required String box, required String key, required T value}) async {
    await Hive.box(box).put(key, value);
  }

  @override
  List<T> readAll<T>({required String box}) {
    return Hive.box(box).values.cast<T>().toList();
  }
}