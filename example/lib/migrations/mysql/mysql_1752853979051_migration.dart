import 'package:finch/mysql.dart';

class Mysql1752853979051Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1752853979051Migration() : super('1752853979051_migration.sql');

  @override
  void up() {
    addSql('''
      CREATE TABLE users (
          id INT AUTO_INCREMENT PRIMARY KEY,
          name VARCHAR(100),
          email VARCHAR(100),
          created_at DATETIME DEFAULT CURRENT_TIMESTAMP
      );
      ''');
  }

  @override
  void down() {
    addSql('DROP TABLE IF EXISTS users;');
  }
}
