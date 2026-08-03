abstract interface class LocalStorage {
  Future<void> init();

  Future<void> write<T>({
    required String box,
    required String key,
    required T value,
  });

  T? read<T>({
    required String box,
    required String key,
  });

  List<T> readAll<T>({
    required String box,
  });

  Future<void> delete({
    required String box,
    required String key,
  });

  Future<void> clear({
    required String box,
  });

  bool containsKey({
    required String box,
    required String key,
  });
}