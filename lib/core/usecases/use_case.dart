abstract interface class UseCase<Type> {
  Future<Type> call();
}