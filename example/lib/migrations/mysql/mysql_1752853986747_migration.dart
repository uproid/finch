import 'package:finch/mysql.dart';

class Mysql1752853986747Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1752853986747Migration() : super('1752853986747_migration.sql');

  @override
  void up() {
    addSql('''
      CREATE TABLE orders (
        id INT AUTO_INCREMENT PRIMARY KEY,
        user_id INT,
        order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES users(id)
      );
      ''');
  }

  @override
  void down() {
    addSql('DROP TABLE IF EXISTS orders;');
  }
}
