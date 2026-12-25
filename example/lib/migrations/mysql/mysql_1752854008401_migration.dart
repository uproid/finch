import 'package:finch/mysql.dart';

class Mysql1752854008401Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1752854008401Migration() : super('1752854008401_migration.sql');

  @override
  void up() {
    addSql('''
      CREATE TABLE order_items (
        id INT AUTO_INCREMENT PRIMARY KEY,
        order_id INT,
        product_id INT,
        quantity INT,
        FOREIGN KEY (order_id) REFERENCES orders(id),
        FOREIGN KEY (product_id) REFERENCES products(id)
      );
      ''');
  }

  @override
  void down() {
    addSql('DROP TABLE IF EXISTS order_items;');
  }
}
