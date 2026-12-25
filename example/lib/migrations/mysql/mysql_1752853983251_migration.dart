import 'package:finch/mysql.dart';

class Mysql1752853983251Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1752853983251Migration() : super('1752853983251_migration.sql');

  @override
  void up() {
    addSql('''
      CREATE TABLE products (
        id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(100),
        price DECIMAL(10, 2),
        stock INT
      );
      ''');
  }

  @override
  void down() {
    addSql('DROP TABLE IF EXISTS products;');
  }
}
