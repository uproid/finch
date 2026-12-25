import 'package:finch/mysql.dart';

class Mysql1754689858075Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1754689858075Migration() : super('1754689858075_migration.sql');

  @override
  void up() {
    addSql('''
      CREATE TABLE IF NOT EXISTS `categories` (
          id INT AUTO_INCREMENT PRIMARY KEY,
          title VARCHAR(255) NOT NULL
      ) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
      ''');
      
    addSql('''
      INSERT INTO
        `categories` (`title`)
      VALUES ('Fiction'),
        ('Non-Fiction'),
        ('Science Fiction'),
        ('Fantasy'),
        ('Mystery'),
        ('Biography'),
        ('History'),
        ('Self-Help'),
        ('Health & Wellness'),
        ('Travel');
      ''');
  }

  @override
  void down() {
    addSql('DROP TABLE IF EXISTS `categories`;');
  }
}
