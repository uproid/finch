import 'package:finch/mysql.dart';

class M3fixDatabase extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.sqlite;

  M3fixDatabase() : super('m3');

  @override
  void up() {
    addSql('''
    ALTER TABLE books
    ADD COLUMN category_id INTEGER DEFAULT NULL;
    ''');
  }

  @override
  void down() {
    addSql('''
    ALTER TABLE books DROP COLUMN category_id;
    ''');
  }
}
