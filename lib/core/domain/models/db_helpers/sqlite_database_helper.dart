import 'package:quizgameflutterapp/core/domain/models/db_helpers/db_helper.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class Sqlite3DatabaseHelper implements DbHelper<Database> {
  Database? database;

  @override
  Future<void> init() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();

    final dbPath = p.join(documentsDirectory.path, 'quiz_database.db');

    database = sqlite3.open(dbPath);
  }

  @override
  Future<void> closeConnection() async {
    database?.dispose();
  }

  @override
  Future<Database?> getObject() async {
    return database;
  }

  @override
  Future<void> dropAll() async {
    final tables = database!.select(
      '''select name from sqlite_master where type='table' and name not like 'sqlite_%' ''',
    );
    database!.execute('BEGIN TRANSACTION');
    try {
      for (final table in tables) {
        database!.execute('DROP TABLE IF EXISTS ${table['name']}');
      }
      database!.execute('COMMIT');
    } catch (e) {
      database!.execute('ROLLBACK');
      rethrow;
    }
  }
}
