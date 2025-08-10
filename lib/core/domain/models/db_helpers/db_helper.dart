abstract class DbHelper<T> {
  Future<void> init();

  Future<void> closeConnection();

  Future<T?> getObject();

  Future<void> dropAll();
}
