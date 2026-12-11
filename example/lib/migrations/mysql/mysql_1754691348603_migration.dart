import 'package:finch/mysql.dart';

class Mysql1754691348603Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1754691348603Migration() : super('1754691348603_migration.sql');

  @override
  void up() {
    addSql('''
      ALTER TABLE `books`
      ADD COLUMN `category_id` INT DEFAULT NULL,
      ADD CONSTRAINT `fk_books_category_id`
      FOREIGN KEY (`category_id`) REFERENCES `categories`(`id`)
      ON DELETE SET NULL ON UPDATE CASCADE;
    ''');
  }

  @override
  void down() {
    addSql('''
      ALTER TABLE `books`
        DROP FOREIGN KEY `fk_books_category_id`,
        DROP COLUMN `category_id`;
    ''');
  }
}
